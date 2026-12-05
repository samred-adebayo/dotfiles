-- lua/config/oxc.lua
-- Shared logic for lsp/oxlint.lua and lsp/oxfmt.lua: decides, per project,
-- which program should run as the oxlint / oxfmt language server.
--
--   1. vite-plus project  -> the project's own `vp lint --lsp` / `vp fmt --lsp`
--                            (only vp reads the lint/fmt blocks in vite.config.ts)
--   2. oxc config file    -> the project's own oxlint/oxfmt in node_modules/.bin,
--                            else brew's copy
--   3. neither            -> nothing starts

local M = {}

-- Config files each tool understands. The .ts/.mts ones need the npm package:
-- brew's oxlint is a native binary that can only read the JSON ones.
local config_files = {
  oxlint = { '.oxlintrc.json', '.oxlintrc.jsonc', 'oxlint.config.ts', 'oxlint.config.mts' },
  oxfmt = { '.oxfmtrc.json', '.oxfmtrc.jsonc', 'oxfmt.config.ts', 'oxfmt.config.mts' },
}

-- The vp subcommand for each tool
local vp_subcommand = { oxlint = 'lint', oxfmt = 'fmt' }

-- What was decided for each project root, so it's only worked out once
local cache = { oxlint = {}, oxfmt = {} }

-- True if the package.json at `path` lists vite-plus as a dependency
local function lists_vite_plus(path)
  local ok, pkg = pcall(vim.json.decode, table.concat(vim.fn.readfile(path), '\n'))
  if not ok or type(pkg) ~= 'table' then
    return false
  end
  for _, field in ipairs({ 'dependencies', 'devDependencies' }) do
    if type(pkg[field]) == 'table' and pkg[field]['vite-plus'] then
      return true
    end
  end
  return false
end

-- Walk up from the file and find the nearest folder whose package.json lists
-- vite-plus and that has vp installed. Looking past the nearest package.json
-- handles monorepos, where vite-plus is often only in the root package.json.
local function find_vite_plus(file)
  for dir in vim.fs.parents(file) do
    local pkg = vim.fs.joinpath(dir, 'package.json')
    local vp = vim.fs.joinpath(dir, 'node_modules/.bin/vp')
    if vim.uv.fs_stat(pkg) and lists_vite_plus(pkg) and vim.fn.executable(vp) == 1 then
      return dir, vp
    end
  end
end

-- Work out how to run `tool` ('oxlint' or 'oxfmt') for this buffer.
-- Returns the project root and remembers the command for it, or nil to not start.
function M.resolve(tool, bufnr)
  local file = vim.api.nvim_buf_get_name(bufnr)
  if file == '' then
    return nil
  end

  -- 1. vite-plus project: run vp itself
  local vp_root, vp = find_vite_plus(file)
  if vp_root then
    local settings = { run = 'onType' }
    if tool == 'oxfmt' then
      -- Point oxfmt at the fmt block in vite.config.ts (same as vite-plus's Zed setup)
      local vite_config = vim.fs.find(
        { 'vite.config.ts', 'vite.config.mts', 'vite.config.js', 'vite.config.mjs' },
        { path = vp_root, upward = true, limit = 1 }
      )[1]
      settings = { run = 'onSave', ['fmt.configPath'] = vite_config }
    end
    cache[tool][vp_root] = {
      cmd = { vp, vp_subcommand[tool], '--lsp' },
      init_options = { settings = settings },
    }
    return vp_root
  end

  -- 2. A project with its own oxlint/oxfmt config file
  local config = vim.fs.find(config_files[tool], { path = vim.fs.dirname(file), upward = true, limit = 1 })[1]
  if not config then
    return nil -- 3. neither: don't start
  end
  local root = vim.fs.dirname(config)

  -- Prefer the project's own copy (same version its scripts and CI use), else brew's
  local local_bin = vim.fs.find('node_modules/.bin/' .. tool, { path = root, upward = true, limit = 1 })[1]
  local bin = local_bin and vim.fn.executable(local_bin) == 1 and local_bin or nil
  if not bin then
    if tool == 'oxlint' and config:match('%.m?ts$') then
      vim.notify('oxlint: ' .. vim.fs.basename(config) .. ' needs the npm oxlint package in this project', vim.log.levels.WARN)
      return nil
    end
    bin = tool -- brew's copy, found through $PATH
  end

  cache[tool][root] = {
    cmd = { bin, '--lsp' },
    init_options = { settings = { run = tool == 'oxlint' and 'onType' or 'onSave' } },
  }
  return root
end

-- Build the vim.lsp.Config for `tool`
function M.config(tool, filetypes)
  return {
    filetypes = filetypes,
    -- Decide the project root (and the command) when a file is opened
    root_dir = function(bufnr, on_dir)
      local root = M.resolve(tool, bufnr)
      if root then
        on_dir(root)
      end
    end,
    -- Start the command chosen for this project
    cmd = function(dispatchers, config)
      local entry = cache[tool][config.root_dir]
      return vim.lsp.rpc.start(entry.cmd, dispatchers)
    end,
    -- Send the settings chosen for this project when the server starts
    before_init = function(params, config)
      params.initializationOptions = cache[tool][config.root_dir].init_options
    end,
  }
end

return M
