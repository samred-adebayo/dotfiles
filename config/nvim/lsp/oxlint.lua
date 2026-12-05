-- lsp/oxlint.lua
-- Oxlint: a fast JavaScript/TypeScript linter. Turned on automatically by lua/config/lsp.lua.
-- Which program runs depends on the project (see lua/config/oxc.lua):
--   vite-plus project -> `vp lint --lsp`, otherwise the project's oxlint or brew's.
-- Only starts in projects that use vite-plus or have an oxlint config file.
-- Install/update brew's copy with:  brew install oxlint

return require('config.oxc').config('oxlint', {
  -- Start it for JS/TS files (and frameworks that contain JS/TS)
  'javascript', 'javascriptreact', 'typescript', 'typescriptreact',
  'vue', 'svelte', 'astro',
})
