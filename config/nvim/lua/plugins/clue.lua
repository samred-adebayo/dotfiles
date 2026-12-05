-- lua/plugins/clue.lua
-- mini.clue: press the start of a key sequence (Space, g, [, ], Ctrl-w, z...)
-- and wait a moment. A popup lists every key that can come next, with its
-- description. Keep typing to narrow it down, Backspace to go back, Esc to cancel.

-- Install it. version: follow tagged releases only (see lua/plugins/init.lua)
vim.pack.add({ { src = "https://github.com/nvim-mini/mini.clue", version = vim.version.range("*") } })

local clue = require("mini.clue")

clue.setup({
  -- The keys that open the popup when you press them and pause
  triggers = {
    -- Space (leader): all my own keys
    { mode = "n", keys = "<Leader>" },
    { mode = "x", keys = "<Leader>" },
    -- g: LSP keys (grn, grr...), comments (gc), and more
    { mode = "n", keys = "g" },
    { mode = "x", keys = "g" },
    -- [ and ]: jump to next / previous (diagnostic, quickfix item, git change...)
    { mode = "n", keys = "[" },
    { mode = "n", keys = "]" },
    -- Ctrl-w: window keys
    { mode = "n", keys = "<C-w>" },
    -- z: folds and scrolling
    { mode = "n", keys = "z" },
    { mode = "x", keys = "z" },
    -- ' and `: jump to a mark (shows what each mark points to)
    { mode = "n", keys = "'" },
    { mode = "n", keys = "`" },
    -- ": pick a register (shows what's in each)
    { mode = "n", keys = '"' },
    { mode = "x", keys = '"' },
    -- Ctrl-r in insert / command mode: paste a register
    { mode = "i", keys = "<C-r>" },
    { mode = "c", keys = "<C-r>" },
  },

  clues = {
    -- Names for my Space groups, shown before you pick one
    { mode = "n", keys = "<Leader>b", desc = "+Buffers" },
    { mode = "n", keys = "<Leader>f", desc = "+Find" },
    { mode = "n", keys = "<Leader>g", desc = "+Git" },
    { mode = "n", keys = "<Leader>q", desc = "+Quickfix" },
    { mode = "n", keys = "<Leader>t", desc = "+Tabs" },
    -- Descriptions for Neovim's built-in keys under the triggers above
    clue.gen_clues.g(),
    clue.gen_clues.windows(),
    clue.gen_clues.z(),
    clue.gen_clues.marks(),
    clue.gen_clues.registers(),
    clue.gen_clues.square_brackets(),
  },

  window = {
    -- Wait half a second before showing the popup (default is 1 second),
    -- so it stays out of the way when you already know the keys
    delay = 500,
    -- Popup width in columns (default 30 cuts off longer descriptions)
    config = { width = 50 },
  },
})

-- mini.clue only adds the popup to normal files and help pages. The file
-- explorer (netrw) and the quickfix list are "unlisted" buffers, so it skips
-- them; turn it on there too, so Ctrl-w / Space hints work in them as well.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("clue-extra-buffers", { clear = true }),
  pattern = { "netrw", "qf" },
  callback = function(args)
    -- Wait until the buffer has finished setting up its own keys
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(args.buf) then
        clue.enable_buf_triggers(args.buf)
      end
    end)
  end,
})
