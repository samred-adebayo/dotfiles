-- lsp/bashls.lua
-- Language server for Bash/sh scripts. Turned on automatically by lua/config/lsp.lua.
-- Install/update with:  brew install bash-language-server
-- (Install shellcheck too if you want lint warnings: brew install shellcheck)

return {
  -- The program Neovim runs to start the server
  cmd = { 'bash-language-server', 'start' },
  -- Start it for shell scripts
  filetypes = { 'sh', 'bash' },
  -- The project root is the nearest folder with .git
  root_markers = { '.git' },
}
