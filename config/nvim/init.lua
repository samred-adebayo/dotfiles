-- Editor settings (leader key, line numbers, tabs, search...). Loaded first so
-- the leader key and options are in place before anything else.
require('config.options')
-- Turns on every language server that has a file in lsp/
require('config.lsp')
-- Custom key mappings
require('config.keymaps')
-- Plugins, one file each in lua/plugins/: catppuccin (colours),
-- mini.statusline (bottom bar), gitsigns (git changes, Space g...),
-- mini.clue (key hints popup) and mini.files (file explorer, Space e).
-- If one fails to load, the rest still do.
require('plugins')
-- Space g g: lazygit in a floating window
require('config.lazygit')
-- Settings for netrw, the built-in explorer (backup to mini.files: :Lexplore)
require('config.explorer')
-- Find files, grep the project, list diagnostics (Space f...)
require('config.search')
-- Quickfix / location list keys (Space q...)
require('config.quickfix')
-- Small automatic behaviours: highlight on yank, reopen files where you left off
require('config.autocmds')
