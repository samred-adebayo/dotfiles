-- Make Space the <Leader> key used in the mappings below
vim.g.mapleader = " "
-- Make Space the <LocalLeader> key too (used by filetype-specific mappings)
vim.g.maplocalleader = " "

-- insert mode
-- j k (typed quickly): leave insert mode, same as Esc (and same as in Zed)
vim.keymap.set("i", "jk", "<Esc>", { desc = "Leave insert mode" })

-- save / quit
-- (Built in: ZZ saves and closes the window, ZQ closes without saving.)
-- Space w: save this file (only writes if something changed)
vim.keymap.set("n", "<Leader>w", "<cmd>update<CR>", { desc = "Save file" })
-- Space W: save every changed file
vim.keymap.set("n", "<Leader>W", "<cmd>wall<CR>", { desc = "Save all files" })
-- Space x: save every changed file and quit Neovim (asks if one can't be saved)
vim.keymap.set("n", "<Leader>x", "<cmd>xall<CR>", { desc = "Save all and quit" })

-- tab creation
-- (desc is the text the Space popup shows next to each key.
--  <cmd>...<CR> runs the command without flashing the command line.)
-- Space t c: open a new tab
vim.keymap.set("n", "<Leader>tc", "<cmd>tabnew<CR>", { desc = "New tab" })
-- Space t n: go to the next tab
vim.keymap.set("n", "<Leader>tn", "<cmd>tabnext<CR>", { desc = "Next tab" })
-- Space t p: go to the previous tab
vim.keymap.set("n", "<Leader>tp", "<cmd>tabprev<CR>", { desc = "Previous tab" })
-- Space t d: close the current tab
vim.keymap.set("n", "<Leader>td", "<cmd>tabclose<CR>", { desc = "Close tab" })

-- buffer
-- Space b n: switch to the next open buffer (file)
vim.keymap.set("n", "<Leader>bn", "<cmd>bnext<CR>", { desc = "Next buffer" })
-- Space b p: switch to the previous open buffer (file)
vim.keymap.set("n", "<Leader>bp", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
-- Space b d: close this buffer (file). Asks to save first if it has changes.
-- If the file is open in a split, that split closes too.
-- (To see all open buffers and pick one: Space f b.)
vim.keymap.set("n", "<Leader>bd", "<cmd>bdelete<CR>", { desc = "Close buffer" })

-- page up / page down
-- Ctrl-u: scroll up half a page, then centre the cursor line on screen
vim.keymap.set("n", "<C-u>", "<C-u>zz")
-- Ctrl-d: scroll down half a page, then centre the cursor line on screen
vim.keymap.set("n", "<C-d>", "<C-d>zz")

-- search
-- Esc: clear the search highlight (hlsearch keeps matches lit until you do)
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR><Esc>", { desc = "Clear search highlight" })

-- moving lines
-- J / K in visual mode: move the selected lines down / up, re-indenting them
-- (:m moves lines, gv reselects them, = fixes the indent).
-- Replaces visual J (join lines; :join still does that) and visual K (look up docs).
vim.keymap.set("x", "J", ":m '>+1<CR>gv=gv", { silent = true, desc = "Move lines down" })
vim.keymap.set("x", "K", ":m '<-2<CR>gv=gv", { silent = true, desc = "Move lines up" })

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
