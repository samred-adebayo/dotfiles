-- lsp/jsonls.lua
-- Language server for JSON (syntax errors, formatting, folding).
-- Turned on automatically by lua/config/lsp.lua.
-- Install/update with:  brew install vscode-langservers-extracted

return {
  -- The program Neovim runs to start the server
  cmd = { 'vscode-json-language-server', '--stdio' },
  -- Start it for JSON and JSON-with-comments files (tsconfig.json, etc.)
  filetypes = { 'json', 'jsonc' },
  -- The project root is the nearest folder with .git
  root_markers = { '.git' },
  -- Options sent once when the server starts
  init_options = {
    -- Let it format JSON with :lua vim.lsp.buf.format()
    provideFormatter = true,
  },
}
