-- lsp/lua_ls.lua
-- Language server for Lua. Turned on automatically by lua/config/lsp.lua.
-- Requires lua-language-server on $PATH:  brew install lua-language-server

return {
  -- The program Neovim runs to start the server
  cmd = { 'lua-language-server' },
  -- Start it only for Lua files
  filetypes = { 'lua' },
  -- The project root is the nearest folder containing one of these files
  root_markers = { '.luarc.json', '.luarc.jsonc', '.stylua.toml', 'stylua.toml', '.git' },
  -- Settings sent to the server
  settings = {
    Lua = {
      -- Neovim embeds LuaJIT, not vanilla Lua 5.1.
      runtime = { version = 'LuaJIT' },
      workspace = {
        -- Don't prompt about third-party libraries
        checkThirdParty = false,
        -- Load Neovim's own Lua files, so `vim.*` is known and autocompletes
        library = { vim.env.VIMRUNTIME },
      },
      -- Send code lens info (e.g. reference counts above functions)
      codeLens = { enable = true },
      -- Send inlay hints (parameter names, types), but no semicolon hints
      hint = { enable = true, semicolon = 'Disable' },
      -- Formatting style (used by format on save): indent with 2 spaces like the rest
      -- of this config. A project's own .editorconfig overrides this.
      format = {
        enable = true,
        defaultConfig = { indent_style = 'space', indent_size = '2' },
      },
    },
  },
}
