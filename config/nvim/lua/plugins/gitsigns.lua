-- lua/plugins/gitsigns.lua
-- gitsigns: git changes in the sign column, plus preview / stage / reset / blame.

-- Install it. version: follow tagged releases only (see lua/plugins/init.lua)
vim.pack.add({ { src = "https://github.com/lewis6991/gitsigns.nvim", version = vim.version.range("*") } })

-- Marks in the sign column: added, changed and deleted lines since the last commit.
require("gitsigns").setup({
  -- Keys that only exist in files tracked by git
  on_attach = function(buf)
    local gitsigns = require("gitsigns")
    local function map(keys, action, desc)
      vim.keymap.set("n", keys, action, { buffer = buf, desc = desc })
    end

    -- ]c / [c: jump to the next / previous changed block.
    -- (In diff mode they keep their built-in meaning: next / previous difference.)
    map("]c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "]c", bang = true })
      else
        gitsigns.nav_hunk("next")
      end
    end, "Next git change")
    map("[c", function()
      if vim.wo.diff then
        vim.cmd.normal({ "[c", bang = true })
      else
        gitsigns.nav_hunk("prev")
      end
    end, "Previous git change")

    -- Space g p: preview what changed in this block (popup)
    map("<Leader>gp", gitsigns.preview_hunk, "Preview git change")
    -- Space g r: undo this block's changes (back to the last commit)
    map("<Leader>gr", gitsigns.reset_hunk, "Reset git change")
    -- Space g s: stage this block (like git add, for just this block)
    map("<Leader>gs", gitsigns.stage_hunk, "Stage git change")
    -- Space g b: who last changed this line, when, and in which commit
    map("<Leader>gb", gitsigns.blame_line, "Blame line")
  end,
})
