-- lua/plugins/statusline.lua
-- mini.statusline: the bar at the bottom.

-- Install it. version: follow tagged releases only (see lua/plugins/init.lua)
vim.pack.add({ { src = "https://github.com/nvim-mini/mini.statusline", version = vim.version.range("*") } })

-- Our own layout, built from mini.statusline's ready-made pieces:
--   left:  mode | branch, changes, diagnostics | short path [+]
--   right: search count, line:column, file type
-- The git branch and +added ~changed -removed counts come from gitsigns.
local statusline = require("mini.statusline")

-- Path of the current file, relative to the folder Neovim was opened in
-- (or starting with ~ outside it). In the file explorer: the folder shown.
local function short_path()
  local name = vim.bo.filetype == "netrw" and vim.b.netrw_curdir or vim.api.nvim_buf_get_name(0)
  if name == nil or name == "" then
    return "[No Name]"
  end
  -- "%" means something special in the statusline, so double any in the path
  return (vim.fn.fnamemodify(name, ":~:."):gsub("%%", "%%%%"))
end

statusline.setup({
  content = {
    active = function()
      -- Each piece hides itself (or shortens) when the window is narrower
      -- than its trunc_width
      -- Mode name (NORMAL, INSERT...) and its colour
      local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
      -- Git branch
      local git = statusline.section_git({ trunc_width = 40 })
      -- Lines added / changed / removed since the last commit
      local diff = statusline.section_diff({ trunc_width = 75 })
      -- Error / warning / info / hint counts
      local diagnostics = statusline.section_diagnostics({ trunc_width = 75 })
      -- Short path, then %m: [+] when unsaved, %r: [RO] when read-only
      local path = short_path() .. "%m%r"
      -- "[2/7]" while searching. Needed because cmdheight=0 hides the command
      -- line, where Neovim normally shows it.
      local search = statusline.section_searchcount({ trunc_width = 75 })

      return statusline.combine_groups({
        { hl = mode_hl, strings = { mode } },
        { hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics } },
        "%<", -- if it doesn't fit, cut from here
        { hl = "MiniStatuslineFilename", strings = { path } },
        "%=", -- everything after this sits on the right
        -- %l:%c is line:column
        { hl = mode_hl, strings = { search, "%l:%c", vim.bo.filetype } },
      })
    end,
  },
})
