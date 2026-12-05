-- lua/config/lazygit.lua
-- Space g g: open lazygit in a floating window over Neovim.
-- Quit lazygit (q) and the window closes, back where you were. Files that
-- lazygit changed (checkout, discard, pull...) reload by themselves, thanks
-- to the "changed outside Neovim" check in autocmds.lua.
-- Needs lazygit:  brew install lazygit

local function open_lazygit()
  if vim.fn.executable("lazygit") == 0 then
    vim.notify("lazygit isn't installed (brew install lazygit)", vim.log.levels.WARN)
    return
  end

  -- An empty scratch buffer for the terminal to run in
  local buf = vim.api.nvim_create_buf(false, true)

  -- A window 95% of the screen, in the middle, with a rounded border
  local width = math.floor(vim.o.columns * 0.95)
  local height = math.floor(vim.o.lines * 0.95)
  local win = vim.api.nvim_open_win(buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    style = "minimal",
    border = "rounded",
    title = " lazygit ",
    title_pos = "center",
  })

  -- Run lazygit in that window (term = true makes it a terminal)
  vim.fn.jobstart({ "lazygit" }, {
    term = true,
    -- Open the repo of the file you're in (or Neovim's folder if it's not in one)
    cwd = vim.fs.root(0, ".git") or vim.fn.getcwd(),
    -- Point lazygit at its config even if Neovim was started without .zshrc
    env = { LG_CONFIG_FILE = vim.env.LG_CONFIG_FILE or vim.fn.expand("~/.config/lazygit/config.yml") },
    -- When lazygit quits, close the window and throw the buffer away
    on_exit = function()
      if vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_close(win, true)
      end
      if vim.api.nvim_buf_is_valid(buf) then
        vim.api.nvim_buf_delete(buf, { force = true })
      end
    end,
  })

  -- Start typing into lazygit straight away (terminal "insert" mode)
  vim.cmd.startinsert()
end

vim.keymap.set("n", "<Leader>gg", open_lazygit, { desc = "Open lazygit" })
