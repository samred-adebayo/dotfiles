-- lua/plugins/files.lua
-- mini.files: the file explorer. Space e opens it in a floating window, with
-- folders shown as columns side by side.
--
-- Moving:   j / k up and down, l open (folder or file), h back up a folder,
--           Enter open the file and close the explorer, q close.
-- Editing:  the list is text you can edit, like any buffer:
--             rename  - change the name
--             delete  - delete the line (dd)
--             new     - type a new line: "notes.md" for a file, "drafts/" for a folder
--             move    - cut the line (dd) and paste it (p) in another folder
--           Nothing happens until you press = , which lists the changes and
--           asks you to confirm.
-- More:     g? shows every key. @ jumps to Neovim's current folder.

-- Install it. version: follow tagged releases only (see lua/plugins/init.lua)
vim.pack.add({ { src = "https://github.com/nvim-mini/mini.files", version = vim.version.range("*") } })

local files = require("mini.files")

files.setup({
  mappings = {
    -- Enter: open the file and close the explorer (l opens it and keeps the
    -- explorer open)
    go_in_plus = "<CR>",
  },
  options = {
    -- Deleted files go to a trash folder instead of being gone for good:
    -- ~/.local/share/nvim/mini.files/trash (empty it now and then)
    permanent_delete = false,
    -- Also use it when Neovim opens a folder (nvim . / :e somefolder/),
    -- instead of netrw
    use_as_default_explorer = true,
  },
  windows = {
    -- Show what's inside the file or folder under the cursor
    preview = true,
    -- Column widths: the one you're in, the others, and the preview
    width_focus = 40,
    width_nofocus = 20,
    width_preview = 70,
  },
})

-- Space e: open the explorer on the file you're in (its folder, with the
-- file under the cursor), or close it if it's open
vim.keymap.set("n", "<Leader>e", function()
  if files.close() then
    return
  end
  local path = vim.api.nvim_buf_get_name(0)
  -- No file (empty buffer, help page...)? Start from Neovim's current folder
  if path == "" or vim.fn.filereadable(path) == 0 then
    path = vim.fn.getcwd()
  end
  files.open(path, false)
end, { desc = "File explorer (this file)" })

-- Space E: open the explorer on Neovim's current folder (the project root)
vim.keymap.set("n", "<Leader>E", function()
  if not files.close() then
    files.open(vim.fn.getcwd(), false)
  end
end, { desc = "File explorer (project)" })
