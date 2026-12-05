-- lua/config/search.lua
-- Finding files, text, buffers and symbols, with built-in features only.
-- All under Space f: ff files, fg grep, fw word, fb buffers, fs / fS symbols,
-- fd diagnostics.
-- Results of grep and the diagnostics list go into the quickfix list:
-- step through it with ]q / [q, open/close it with :copen / :cclose.
-- Needs ripgrep:  brew install ripgrep

-- grep -----------------------------------------------------------------------

-- Which files ripgrep skips, for both grep and find:
--   --hidden            include dotfiles (.github/, .eslintrc...)
--   --no-require-git    follow .gitignore even in folders that aren't git repos
--   --glob=!.git        never look inside .git/
--   --glob=!node_modules  never look inside node_modules/, even with no .gitignore
local rg_ignore = "--hidden --no-require-git --glob=!.git --glob=!node_modules"

-- :grep runs ripgrep with the rules above, ignoring case unless the pattern
-- has a capital. One result per matching line (--vimgrep would list a line once
-- per match). (Neovim's default runs rg with -uu, which also searches ignored files.)
vim.o.grepprg = "rg --no-heading --with-filename --line-number --column --color=never --smart-case " .. rg_ignore
-- How to read ripgrep's output: file:line:column:text
vim.o.grepformat = "%f:%l:%c:%m"

-- Run :grep for `pattern` (extra rg flags in `flags`) and open the results
local function grep(pattern, flags)
  if not pattern or pattern == "" then
    return
  end
  -- Quote the pattern for the shell, and escape | so Neovim doesn't treat it
  -- as the start of another command
  local arg = vim.fn.escape(vim.fn.shellescape(pattern, true), "|")
  vim.cmd("silent grep! " .. (flags or "") .. arg)
  if #vim.fn.getqflist() == 0 then
    vim.notify("No matches for " .. pattern)
  else
    vim.cmd("copen")
  end
end

-- Space f g: ask for a pattern and search the whole project for it
vim.keymap.set("n", "<Leader>fg", function()
  vim.ui.input({ prompt = "Grep: " }, function(pattern)
    grep(pattern)
  end)
end, { desc = "Grep project" })

-- Space f w: search the project for the word under the cursor (whole word, exact text)
vim.keymap.set("n", "<Leader>fw", function()
  grep(vim.fn.expand("<cword>"), "--word-regexp --fixed-strings ")
end, { desc = "Grep word under cursor" })

-- find -----------------------------------------------------------------------

-- The project's file list, fetched once each time you start typing a : command
local file_cache = nil

-- True if Neovim's current folder is your home folder. Listing every file
-- there (hundreds of thousands) freezes Neovim for seconds, so :find skips it.
local function in_home()
  return vim.fs.normalize(vim.fn.getcwd()) == vim.fs.normalize(vim.env.HOME)
end

-- Called by :find to get file names. Lists the files with ripgrep (same skip
-- rules as grep), then fuzzy-matches what you typed: "kmp" finds keymaps.lua.
function _G.rg_find(text, _)
  -- In the home folder, suggest nothing rather than freeze (see in_home above)
  if in_home() then
    return {}
  end
  if not file_cache then
    local cmd = vim.list_extend({ "rg", "--files" }, vim.split(rg_ignore, " "))
    local result = vim.system(cmd, { text = true }):wait()
    file_cache = vim.split(result.stdout or "", "\n", { trimempty = true })
  end
  if text == "" then
    return file_cache
  end
  return vim.fn.matchfuzzy(file_cache, text)
end
vim.o.findfunc = "v:lua.rg_find"

-- Space f f: start typing :find to open a file by (fuzzy) name.
-- In the home folder it says so instead: open Neovim inside a project, or
-- switch to one with  :cd ~/projects/something
vim.keymap.set("n", "<Leader>ff", function()
  if in_home() then
    -- (scheduled: a message can't be shown while the key is still being worked out)
    vim.schedule(function()
      vim.notify("Not in a project (Neovim is in your home folder). :cd into one first.", vim.log.levels.WARN)
    end)
    return ""
  end
  return ":find "
end, { expr = true, desc = "Find file" })

-- buffers --------------------------------------------------------------------

-- Space f b: list open buffers (files), most recently used first. Type part of
-- a name to narrow it down, Ctrl-n / Ctrl-p to move, Ctrl-y to pick, Enter to open.
vim.keymap.set("n", "<Leader>fb", ":buffer ", { desc = "Find buffer" })

-- symbols --------------------------------------------------------------------

-- Space f s: list the symbols (functions, variables, types...) in this file,
-- in a small window next to the code. Enter jumps to one. (Same as gO.)
vim.keymap.set("n", "<Leader>fs", vim.lsp.buf.document_symbol, { desc = "Symbols in file" })

-- Space f S: ask for a name and list matching symbols across the whole project
-- in the quickfix list
vim.keymap.set("n", "<Leader>fS", function()
  vim.lsp.buf.workspace_symbol()
end, { desc = "Symbols in project" })

-- command-line completion as you type -------------------------------------

-- Show suggestions while typing a : command (so :find lists files straight away).
-- Ctrl-n / Ctrl-p (or Tab) move through them, Ctrl-y picks, Ctrl-e closes.
vim.api.nvim_create_autocmd("CmdlineChanged", {
  group = vim.api.nvim_create_augroup("cmdline-autocomplete", { clear = true }),
  pattern = ":",
  callback = function()
    vim.fn.wildtrigger()
  end,
})
-- Refresh the :find file list each time a new : command starts
vim.api.nvim_create_autocmd("CmdlineEnter", {
  group = "cmdline-autocomplete",
  pattern = ":",
  callback = function()
    file_cache = nil
  end,
})
-- noselect: don't pre-pick a suggestion; lastused: buffers you used most recently first
vim.o.wildmode = "noselect:lastused,full"
-- Show the suggestions in a popup menu, and match loosely ("kmp" finds
-- keymaps.lua) for buffers, commands, options...
vim.o.wildoptions = "pum,fuzzy"
-- Keep Up / Down for command history, even while the suggestions are showing
vim.keymap.set("c", "<Up>", function() return vim.fn.wildmenumode() == 1 and "<C-e><Up>" or "<Up>" end, { expr = true })
vim.keymap.set("c", "<Down>", function() return vim.fn.wildmenumode() == 1 and "<C-e><Down>" or "<Down>" end, { expr = true })

-- diagnostics list -----------------------------------------------------------

-- Space f d: put every error/warning from all open files into the quickfix list
-- and open it (step through them with ]q / [q)
vim.keymap.set("n", "<Leader>fd", function()
  vim.diagnostic.setqflist()
end, { desc = "List all diagnostics" })
