-- Editor settings (leader key, line numbers, tabs, search...). Loaded first so
-- the leader key and options are in place before anything else.
require('config.options')
-- Turns on every language server that has a file in lsp/
require('config.lsp')
-- Custom key mappings
require('config.keymaps')
-- Plugins, one file each in lua/plugins/: catppuccin (colours),
-- mini.statusline (bottom bar), gitsigns (git changes, Space g...) and
-- mini.clue (key hints popup). If one fails to load, the rest still do.
require('plugins')
-- Space g g: lazygit in a floating window
require('config.lazygit')
-- File explorer (netrw) settings and its Space e toggle
require('config.explorer')
-- Find files, grep the project, list diagnostics (Space f...)
require('config.search')
-- Quickfix / location list keys (Space q...)
require('config.quickfix')
-- Small automatic behaviours: highlight on yank, reopen files where you left off
require('config.autocmds')
