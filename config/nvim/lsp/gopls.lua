-- lsp/gopls.lua
-- Go language server. Turned on automatically by lua/config/lsp.lua.
-- Uses the same binary as Zed: ~/go/bin/gopls (found through $PATH).
-- Install/update with:  go install golang.org/x/tools/gopls@latest

return {
  -- The program Neovim runs to start the server
  cmd = { 'gopls' },
  -- Start it for Go code, go.mod, go.work and Go template files
  filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
  -- Project root, in order of priority: a go.work workspace, then the
  -- nearest go.mod module, then the nearest .git folder
  root_markers = { { 'go.work' }, { 'go.mod' }, { '.git' } },
  -- Settings sent to the server
  settings = {
    gopls = {
      -- Extra hints shown inline (only visible once inlay hints are turned on)
      hints = {
        assignVariableTypes = true,
        compositeLiteralFields = true,
        compositeLiteralTypes = true,
        constantValues = true,
        functionTypeParameters = true,
        parameterNames = true,
        rangeVariableTypes = true,
      },
    },
  },
}
