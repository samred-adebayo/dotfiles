-- lua/config/explorer.lua
-- netrw, the file explorer built into Neovim. The main explorer is now
-- mini.files on Space e (lua/plugins/files.lua), which also opens folders
-- (nvim .). netrw is kept as a backup: open it as a side panel with :Lexplore
-- Inside it: Enter opens a file/folder, - goes up a folder, % new file,
-- d new folder, R rename, D delete. Press F1 for the full list.

-- Show the files as a tree (folders expand in place) instead of a flat list
vim.g.netrw_liststyle = 3
-- Hide the help banner at the top
vim.g.netrw_banner = 0
-- The side panel from :Lexplore takes 25% of the window width
vim.g.netrw_winsize = 25
-- Open files in a normal window, not a new split or tab
-- (with :Lexplore, that's the window to the right of the explorer)
vim.g.netrw_browse_split = 0
-- Keep the explorer out of the "alternate file", so Ctrl-^ jumps back to the
-- previous real file instead of to the explorer
vim.g.netrw_altfile = 1
