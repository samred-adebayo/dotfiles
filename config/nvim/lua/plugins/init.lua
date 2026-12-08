-- lua/plugins/init.lua
-- The (few) plugins, one file each in this folder. Each file installs its own
-- plugin with Neovim's built-in installer vim.pack, then sets it up.
--   First start downloads them into ~/.local/share/nvim/site/pack/core/opt/.
--   The exact versions are recorded in ~/.config/nvim/nvim-pack-lock.json.
--   Each plugin follows its tagged releases (version = ... in its file), so
--   updates skip half-finished code. Update them with:  :lua vim.pack.update()
-- To add a plugin: make a file here and add a load(...) line below.
-- To remove one: delete its file and its line below, then
--   :lua vim.pack.del({ "plugin-name" })   (deletes the downloaded copy)

-- Load one plugin file. If it fails (a bad update, no internet on the very
-- first start...), show the error and carry on, so the other plugins and the
-- rest of the config (Space e, Space f, lazygit...) still work.
local function load(name)
  local ok, err = pcall(require, name)
  if not ok then
    vim.notify("Couldn't load " .. name .. ":\n" .. tostring(err), vim.log.levels.ERROR)
  end
end

-- Colour scheme first, so everything after it draws in its colours
load("plugins.colorscheme")
-- Bottom bar: mode, git, diagnostics, file, position
load("plugins.statusline")
-- Git changes in the sign column, plus Space g keys
load("plugins.gitsigns")
-- Popup listing the keys that can follow Space, g, [, ], Ctrl-w...
load("plugins.clue")
-- File explorer on Space e (floating, edit files like text)
load("plugins.files")
