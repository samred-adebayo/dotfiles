-- lsp/html.lua
-- Language server for HTML (also understands CSS and JS inside <style>/<script>).
-- Turned on automatically by lua/config/lsp.lua.
-- Install/update with:  brew install vscode-langservers-extracted

return {
  -- The program Neovim runs to start the server
  cmd = { 'vscode-html-language-server', '--stdio' },
  -- Start it for HTML files
  filetypes = { 'html' },
  -- The project root is the nearest folder with package.json or .git
  root_markers = { 'package.json', '.git' },
  -- Options sent once when the server starts
  init_options = {
    -- Let it format HTML with :lua vim.lsp.buf.format()
    provideFormatter = true,
    -- Also check CSS and JavaScript written inside the HTML file
    embeddedLanguages = { css = true, javascript = true },
    configurationSection = { 'html', 'css', 'javascript' },
  },
}
