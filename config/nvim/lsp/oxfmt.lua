-- lsp/oxfmt.lua
-- Oxfmt: a fast JavaScript/TypeScript formatter. Turned on automatically by lua/config/lsp.lua.
-- Format the file with:  :lua vim.lsp.buf.format()
-- Which program runs depends on the project (see lua/config/oxc.lua):
--   vite-plus project -> `vp fmt --lsp`, otherwise the project's oxfmt or brew's.
-- Only starts in projects that use vite-plus or have an oxfmt config file.
-- Install/update brew's copy with:  brew install oxfmt

return require('config.oxc').config('oxfmt', {
  -- Start it for JS/TS files (and frameworks that contain JS/TS)
  'javascript', 'javascriptreact', 'typescript', 'typescriptreact',
  'vue', 'svelte', 'astro',
})
