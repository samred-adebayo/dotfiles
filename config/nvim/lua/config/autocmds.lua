-- lua/config/autocmds.lua
-- Small automatic behaviours (autocmds = "when X happens, do Y").

local group = vim.api.nvim_create_augroup("my-autocmds", { clear = true })

-- Briefly highlight the text you just yanked (copied), so you can see what was copied
vim.api.nvim_create_autocmd("TextYankPost", {
  group = group,
  callback = function()
    vim.hl.on_yank()
  end,
})

-- When you open a file, jump back to where the cursor was when you last left it.
-- (Neovim remembers this in its history file; this just uses it.)
vim.api.nvim_create_autocmd("BufReadPost", {
  group = group,
  callback = function(args)
    -- Skip git commit messages and rebase lists: those should start at the top
    local name = vim.fs.basename(vim.api.nvim_buf_get_name(args.buf))
    if name == "COMMIT_EDITMSG" or name == "git-rebase-todo" then
      return
    end
    -- The '"' mark is the last cursor position in this file
    local mark = vim.api.nvim_buf_get_mark(args.buf, '"')
    local line_count = vim.api.nvim_buf_line_count(args.buf)
    -- Only jump if that line still exists (the file may have got shorter)
    if mark[1] > 0 and mark[1] <= line_count then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Check whether open files changed outside Neovim (Claude, a formatter,
-- git checkout...) when you come back to Neovim, switch buffer or leave a
-- terminal. With autoread on, unchanged-in-Neovim files reload by themselves.
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "TermClose", "TermLeave" }, {
  group = group,
  callback = function()
    -- :checktime can't run while typing a : command
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

-- Say so when a file was reloaded, so it doesn't change silently
vim.api.nvim_create_autocmd("FileChangedShellPost", {
  group = group,
  callback = function(args)
    vim.notify("Reloaded " .. vim.fn.fnamemodify(args.file, ":~:.") .. " (changed outside Neovim)")
  end,
})
