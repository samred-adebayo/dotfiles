-- lsp/tailwindcss.lua
-- Tailwind CSS: class name completion, hover previews and linting.
-- Turned on automatically by lua/config/lsp.lua.
-- Install/update with:  brew install tailwindcss-language-server

return {
  -- The program Neovim runs to start the server
  cmd = { 'tailwindcss-language-server', '--stdio' },
  -- Start it for files where Tailwind classes are written
  filetypes = {
    'html', 'css', 'scss',
    'javascriptreact', 'typescriptreact',
    'vue', 'svelte', 'astro',
  },
  -- The project root: a Tailwind/PostCSS config, else package.json, else .git.
  -- (Tailwind v4 has no config file, so package.json is the usual root.)
  root_markers = {
    {
      'tailwind.config.js', 'tailwind.config.cjs', 'tailwind.config.mjs', 'tailwind.config.ts',
      'postcss.config.js', 'postcss.config.cjs', 'postcss.config.mjs', 'postcss.config.ts',
    },
    { 'package.json' },
    { '.git' },
  },
  -- Don't start for loose files outside any project
  workspace_required = true,
  -- Settings sent to the server
  settings = {
    tailwindCSS = {
      -- Report problems like conflicting classes
      validate = true,
      lint = {
        cssConflict = 'warning',
        invalidApply = 'error',
        invalidConfigPath = 'error',
        invalidScreen = 'error',
        invalidTailwindDirective = 'error',
        invalidVariant = 'error',
        recommendedVariantOrder = 'warning',
      },
      -- HTML/JSX attributes that contain Tailwind classes
      classAttributes = { 'class', 'className', 'class:list', 'classList', 'ngClass' },
    },
  },
}
