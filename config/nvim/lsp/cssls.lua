-- lsp/cssls.lua
-- Language server for CSS, SCSS and Less. Turned on automatically by lua/config/lsp.lua.
-- Install/update with:  brew install vscode-langservers-extracted

return {
  -- The program Neovim runs to start the server
  cmd = { 'vscode-css-language-server', '--stdio' },
  -- Start it for stylesheet files
  filetypes = { 'css', 'scss', 'less' },
  -- The project root is the nearest folder with package.json or .git
  root_markers = { 'package.json', '.git' },
  -- Options sent once when the server starts
  init_options = {
    -- Let it format stylesheets with :lua vim.lsp.buf.format()
    provideFormatter = true,
  },
  -- Settings sent to the server
  settings = {
    css = {
      validate = true,
      -- Don't flag Tailwind's @tailwind / @apply / @theme as unknown (same as in Zed)
      lint = { unknownAtRules = 'ignore' },
    },
    scss = { validate = true },
    less = { validate = true },
  },
}
