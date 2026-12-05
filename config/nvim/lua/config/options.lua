-- Make Space the <Leader> key. Set first, before any file makes a mapping:
-- a <Leader> mapping made earlier would be stuck on the old leader (\).
vim.g.mapleader = " "
-- Make Space the <LocalLeader> key too (used by filetype-specific mappings)
vim.g.maplocalleader = " "

-- Use full 24-bit colour in the terminal so colour schemes look right
vim.opt.termguicolors = true

-- Show the line number of the current line
vim.o.number = true
-- Show other line numbers relative to the cursor (handy for 5j, 3k...)
vim.o.relativenumber = true
-- A tab character is displayed 2 columns wide
vim.o.tabstop = 2
-- Pressing <Tab> / <BS> in insert mode moves 2 columns
vim.o.softtabstop = 2
-- >>, << and auto-indent move lines by 2 columns
vim.o.shiftwidth = 2
-- Insert spaces instead of tab characters
vim.o.expandtab = true

-- Keep undo history in a file, so you can undo after closing and reopening
vim.o.undofile =  true
-- Reload a file automatically when it changes outside Neovim
-- (autocmds.lua makes Neovim check for changes when you come back to it)
vim.o.autoread = true
-- :q with unsaved changes asks "Save changes?" instead of showing an error
vim.o.confirm = true
-- One status line across the bottom, shared by all windows
vim.o.laststatus = 3
-- Hide the command line until you type : (gives one more line of text)
-- (Neovim marks this experimental; it works better with ui2 below.)
vim.o.cmdheight = 0
-- ui2: Neovim's new (experimental) way of showing messages. Messages pop up
-- in a small window at the bottom right for 4 seconds instead of "Press ENTER"
-- prompts; long ones are cut short with [+N] (g< shows them in full).
-- To go back: delete this block and set cmdheight = 1 above.
-- (pcall: if a future Neovim moves or renames it, just skip it.)
pcall(function()
  require("vim._core.ui2").enable({
    msg = {
      -- Show messages in the pop-up window, since there's no command line
      targets = "msg",
    },
  })
end)

-- Searches ignore upper/lower case
vim.o.ignorecase = true
-- ...unless you type a capital letter: /foo matches Foo, /Foo only matches Foo
vim.o.smartcase = true
-- Highlight every match of the last search
vim.o.hlsearch = true
-- Jump to and highlight matches as you type the search
vim.o.incsearch = true
-- A new line starts with the same indent as the line above
vim.o.autoindent = true
-- Add extra indent after {, if, function... in code
vim.o.smartindent = true

-- Always show the sign column (diagnostics, git marks) so text doesn't shift
vim.o.signcolumn = "yes"
-- Highlight the line the cursor is on
vim.o.cursorline = true
-- Keep 8 lines visible above/below the cursor when scrolling
vim.o.scrolloff = 8

-- New splits open to the right (:vsplit) and below (:split)
vim.o.splitright = true
vim.o.splitbelow = true

-- Yank and paste use the macOS clipboard, so y / p work with other apps
vim.o.clipboard = "unnamedplus"

-- Rounded borders on popups: hover, diagnostics, signature help...
vim.o.winborder = "rounded"
-- ...and on the completion menu
vim.o.pumborder = "rounded"

-- completion
-- Show the completion menu automatically as you type
vim.o.autocomplete = true
-- Where suggestions come from, in order: the language server (o), this file (.),
-- other open windows (w) and other open files (b)
vim.o.complete = "o,.,w,b"
-- menuone: show the menu even for one match; noselect: don't pre-pick an item
-- (so Enter is a plain new line); popup: show docs for the item next to the menu
vim.o.completeopt = "menuone,noselect,popup"
