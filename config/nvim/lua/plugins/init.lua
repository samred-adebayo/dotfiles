-- lua/plugins/init.lua
-- The (few) plugins, one file each in this folder. Each file installs its own
-- plugin with Neovim's built-in installer vim.pack, then sets it up.
--   First start downloads them into ~/.local/share/nvim/site/pack/core/opt/.
--   The exact versions are recorded in ~/.config/nvim/nvim-pack-lock.json.
--   Update them with:  :lua vim.pack.update()
-- To add a plugin: make a file here and require it below.
-- To remove one: delete its file and its line below, then
--   :lua vim.pack.del({ "plugin-name" })   (deletes the downloaded copy)

-- Colour scheme first, so everything after it draws in its colours
require("plugins.colorscheme")
-- Bottom bar: mode, git, diagnostics, file, position
require("plugins.statusline")
-- Git changes in the sign column, plus Space g keys
require("plugins.gitsigns")
-- Popup listing the keys that can follow Space, g, [, ], Ctrl-w...
require("plugins.clue")
