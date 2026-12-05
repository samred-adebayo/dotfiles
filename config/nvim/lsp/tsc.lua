-- lsp/tsc.lua
-- TypeScript/JavaScript language server: TypeScript 7's native `tsc --lsp`.
-- Turned on automatically by lua/config/lsp.lua.
-- Requires TypeScript 7+:  brew install typescript

-- Remembers which tsc binary each project uses, so it's only looked up once
local bin_cache = {} ---@type table<string, string>

-- True if `bin` exists and is TypeScript 7+ (older tsc has no --lsp)
local function supports_lsp(bin)
  if vim.fn.executable(bin) ~= 1 then
    return false
  end
  local out = vim.system({ bin, '--version' }, { text = true }):wait()
  local version = vim.version.parse(out.stdout or '')
  return out.code == 0 and version ~= nil and version.major >= 7
end

---@type vim.lsp.Config
return {
  -- Start the tsc picked in root_dir below (falls back to plain `tsc` on $PATH)
  cmd = function(dispatchers, config)
    local cmd = bin_cache[(config or {}).root_dir] or 'tsc'
    return vim.lsp.rpc.start({ cmd, '--lsp', '--stdio' }, dispatchers)
  end,

  -- Start it for JS/TS files, including JSX/TSX
  filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },

  -- Pick the project root and the tsc binary to use
  root_dir = function(bufnr, on_dir)
    -- Deno projects use their own server, so don't attach there
    if vim.fs.root(bufnr, { 'deno.json', 'deno.jsonc', 'deno.lock' }) then
      return
    end

    -- Project root: nearest lockfile, else nearest .git, else the current folder
    local root = vim.fs.root(bufnr, {
      { 'package-lock.json', 'yarn.lock', 'pnpm-lock.yaml', 'bun.lockb', 'bun.lock' },
      { '.git' },
    }) or vim.fn.getcwd()

    if bin_cache[root] then
      return on_dir(root)
    end

    -- Prefer the project's own tsc 7+, then fall back to brew's on $PATH
    for _, bin in ipairs({ vim.fs.joinpath(root, 'node_modules/.bin/tsc'), 'tsc' }) do
      if supports_lsp(bin) then
        bin_cache[root] = bin
        return on_dir(root)
      end
    end

    vim.notify('tsc: no TypeScript 7+ found (brew install typescript)', vim.log.levels.WARN)
  end,

  -- Settings sent to the server
  settings = {
    ['js/ts'] = {
      -- Extra hints shown inline (only visible once inlay hints are turned on)
      inlayHints = {
        parameterNames = { enabled = 'literals', suppressWhenArgumentMatchesName = true },
        parameterTypes = { enabled = true },
        variableTypes = { enabled = true },
        propertyDeclarationTypes = { enabled = true },
        functionLikeReturnTypes = { enabled = true },
        enumMemberValues = { enabled = true },
      },
      -- Code lens: "N references" above every function
      referencesCodeLens = {
        enabled = true,
        showOnAllFunctions = true,
      },
      -- Code lens: "N implementations" above interfaces and class methods
      implementationsCodeLens = {
        enabled = true,
        showOnInterfaceMethods = true,
        showOnAllClassMethods = true,
      },
    },
  },
}
