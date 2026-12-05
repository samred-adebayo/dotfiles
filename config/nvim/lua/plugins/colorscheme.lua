-- lua/plugins/colorscheme.lua
-- Catppuccin colour scheme, the Mocha (dark) flavour - same as Zed.

-- Install it (the repo is called "nvim", so give it a clearer name).
-- version: follow tagged releases only (see lua/plugins/init.lua)
vim.pack.add({
  { src = "https://github.com/catppuccin/nvim", name = "catppuccin", version = vim.version.range("*") },
})

require("catppuccin").setup({
  -- Mocha is the dark flavour, the same one Zed uses ("Catppuccin Mocha")
  flavour = "mocha",
  -- Draw no background, so the terminal's own (Rex: #0d1117) shows through.
  -- Change Rex's theme and Neovim follows.
  transparent_background = true,
  -- Backup: set the background colour yourself instead (same colour as Zed).
  -- To use it, set transparent_background = false and uncomment these lines.
  -- color_overrides = {
  --   mocha = {
  --     base = "#0d1117",   -- main background (Rex's terminal background)
  --     mantle = "#090c10", -- a step darker: popups, side windows
  --     crust = "#06080b",  -- darkest: borders, some bars
  --   },
  -- },
  integrations = {
    -- Colours for the statusline: a different colour for each mode
    mini = { enabled = true },
    -- Colours for gitsigns' added / changed / deleted marks
    gitsigns = true,
  },
})

-- Switch to it (same as typing :colorscheme catppuccin)
vim.cmd.colorscheme("catppuccin")
