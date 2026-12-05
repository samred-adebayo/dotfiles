-- Make Space the <Leader> key used in the mappings below
vim.g.mapleader = " "
-- Make Space the <LocalLeader> key too (used by filetype-specific mappings)
vim.g.maplocalleader = " "

-- insert mode
-- j k (typed quickly): leave insert mode, same as Esc (and same as in Zed)
vim.keymap.set("i", "jk", "<Esc>", { desc = "Leave insert mode" })

-- tab creation
-- Space t c: open a new tab
vim.keymap.set("n", "<Leader>tc", ":tabnew<CR>")
-- Space t n: go to the next tab
vim.keymap.set("n", "<Leader>tn", ":tabnext<CR>")
-- Space t p: go to the previous tab
vim.keymap.set("n", "<Leader>tp", ":tabprev<CR>")
-- Space t d: close the current tab
vim.keymap.set("n", "<Leader>td", ":tabclose<CR>")

-- buffer
-- Space b n: switch to the next open buffer (file)
vim.keymap.set("n", "<Leader>bn", ":bn<CR>")
-- Space b p: switch to the previous open buffer (file)
vim.keymap.set("n", "<Leader>bp", ":bp<CR>")

-- page up / page down
-- Ctrl-u: scroll up half a page, then centre the cursor line on screen
vim.keymap.set("n", "<C-u>", "<C-u>zz")
-- Ctrl-d: scroll down half a page, then centre the cursor line on screen
vim.keymap.set("n", "<C-d>", "<C-d>zz")

-- Other keymaps live next to their settings:
--   Space e (file explorer)                      -> lua/config/explorer.lua
--   Space f f/g/w/b/s/S/d (find, grep, buffers, symbols, diagnostics)
--                                                -> lua/config/search.lua
--   Space q q/l/o/n/f/F (quickfix and location lists) -> lua/config/quickfix.lua

-- lsp
-- g h: hover - show the type and docs for the thing under the cursor
-- in a popup (same as K). Press it again to jump into the popup, q to close.
-- (Replaces Neovim's rarely used built-in gh, "start Select mode".)
vim.keymap.set("n", "gh", vim.lsp.buf.hover, { desc = "LSP hover" })
