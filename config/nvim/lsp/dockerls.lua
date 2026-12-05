-- lsp/dockerls.lua
-- Language server for Dockerfiles. Turned on automatically by lua/config/lsp.lua.
-- Install/update with:  brew install dockerfile-language-server

return {
  -- The program Neovim runs to start the server
  cmd = { 'docker-langserver', '--stdio' },
  -- Start it for Dockerfiles (Dockerfile, Dockerfile.dev, app.Dockerfile...)
  filetypes = { 'dockerfile' },
  -- The project root is the nearest folder with a Dockerfile or .git
  root_markers = { 'Dockerfile', '.git' },
}
