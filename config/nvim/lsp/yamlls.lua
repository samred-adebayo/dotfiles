-- lsp/yamlls.lua
-- Language server for YAML. Checks files like GitHub workflows and docker-compose
-- against their schemas (downloaded from schemastore.org).
-- Turned on automatically by lua/config/lsp.lua.
-- Install/update with:  brew install yaml-language-server

return {
  -- The program Neovim runs to start the server
  cmd = { 'yaml-language-server', '--stdio' },
  -- Start it for YAML files
  filetypes = { 'yaml', 'yaml.docker-compose', 'yaml.gitlab' },
  -- The project root is the nearest folder with .git
  root_markers = { '.git' },
  -- Settings sent to the server
  settings = {
    -- Don't send usage data to Red Hat
    redhat = { telemetry = { enabled = false } },
    yaml = {
      -- Pick a schema automatically from the file name (workflows, compose files...)
      schemaStore = { enable = true },
    },
  },
}
