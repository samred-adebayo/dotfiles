-- lua/config/quickfix.lua
-- Keys for working with the quickfix list (the list that grep, Space fd and
-- Space fS fill) and the location list (the per-window list Space fs fills).
--
-- Moving through a list is built in, no keys needed here:
--   ]q / [q  next / previous item      ]Q / [Q  last / first item
--   ]l / [l  same for the location list
--   Enter    in the list window: jump to that item

-- The built-in cfilter plugin adds :Cfilter, used by Space qf / qF below
vim.cmd.packadd("cfilter")

-- True if the quickfix window is open in this tab
local function quickfix_open()
  return vim.fn.getqflist({ winid = 0 }).winid ~= 0
end

-- True if this window's location list window is open
local function loclist_open()
  return vim.fn.getloclist(0, { winid = 0 }).winid ~= 0
end

-- Run a list command, showing a short message instead of an error
-- (e.g. "No location list", "At bottom of quickfix stack")
local function try(cmd)
  local ok, err = pcall(vim.cmd, cmd)
  if not ok then
    vim.notify((tostring(err):gsub("^.-:E%d+: ", "")), vim.log.levels.INFO)
  end
end

-- Space q q: open the quickfix window, or close it if it's open
vim.keymap.set("n", "<Leader>qq", function()
  try(quickfix_open() and "cclose" or "copen")
end, { desc = "Toggle quickfix list" })

-- Space q l: open the location list window, or close it if it's open
vim.keymap.set("n", "<Leader>ql", function()
  try(loclist_open() and "lclose" or "lopen")
end, { desc = "Toggle location list" })

-- Space q o / q n: go back to an older list / forward to a newer one.
-- Neovim keeps your last 10 lists, so after a grep then a diagnostics list
-- you can still get back to the grep results.
vim.keymap.set("n", "<Leader>qo", function() try("colder") end, { desc = "Older quickfix list" })
vim.keymap.set("n", "<Leader>qn", function() try("cnewer") end, { desc = "Newer quickfix list" })

-- Ask for a pattern and filter the quickfix list with it.
-- keep = true keeps the matching items, false removes them.
-- (Filtering makes a new list, so Space qo gets the full one back.)
local function filter(keep)
  vim.ui.input({ prompt = keep and "Keep items matching: " or "Remove items matching: " }, function(pattern)
    if pattern and pattern ~= "" then
      vim.cmd.Cfilter({ args = { pattern }, bang = not keep })
    end
  end)
end

-- Space q f: keep only the items matching a pattern (in file name or text)
vim.keymap.set("n", "<Leader>qf", function() filter(true) end, { desc = "Filter quickfix: keep" })
-- Space q F: remove the items matching a pattern
vim.keymap.set("n", "<Leader>qF", function() filter(false) end, { desc = "Filter quickfix: remove" })

-- Keys inside the quickfix / location list window -----------------------------

-- Remove the item under the cursor from the list shown in this window
local function remove_item()
  local is_loclist = vim.fn.win_gettype() == "loclist"
  local items = is_loclist and vim.fn.getloclist(0) or vim.fn.getqflist()
  local line = vim.fn.line(".")
  table.remove(items, line)
  if is_loclist then
    vim.fn.setloclist(0, items, "r")
  else
    vim.fn.setqflist(items, "r")
  end
  -- Keep the cursor on the same row (or the new last row)
  if #items > 0 then
    vim.api.nvim_win_set_cursor(0, { math.min(line, #items), 0 })
  end
end

vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("quickfix-keys", { clear = true }),
  pattern = "qf",
  callback = function(args)
    -- q: close the list window
    vim.keymap.set("n", "q", "<cmd>close<CR>", { buffer = args.buf, desc = "Close list" })
    -- dd: remove this item from the list (e.g. to trim a grep before acting on it)
    vim.keymap.set("n", "dd", remove_item, { buffer = args.buf, desc = "Remove item" })
  end,
})
