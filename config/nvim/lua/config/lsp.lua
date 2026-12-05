-- Path to the lsp/ folder in your config (~/.config/nvim/lsp)
local lsp_dir = vim.fn.stdpath('config') .. '/lsp'
-- Go through every file in that folder...
for _, file in ipairs(vim.fn.readdir(lsp_dir)) do
  -- ...take the name without .lua (lua_ls.lua -> lua_ls)...
  local name = file:match('^(.*)%.lua$')
  -- ...and turn that language server on
  if name then vim.lsp.enable(name) end
end

-- Inlay hints: turned off for now (uncomment the block below to bring them back)
-- -- When any language server attaches to a buffer...
-- vim.api.nvim_create_autocmd('LspAttach', {
--   callback = function(args)
--     local client = vim.lsp.get_client_by_id(args.data.client_id)
--     -- ...and it can send inlay hints, show them in that buffer
--     if client and client:supports_method('textDocument/inlayHint') then
--       vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
--     end
--   end,
-- })

-- Code lens: show info like "3 references" on its own line above functions,
-- for every server that sends it. Run the one on the cursor line with grx.
vim.lsp.codelens.enable(true)

-- Diagnostics: show each error/warning message as grey text at the end of its
-- line (off by default since Neovim 0.11). Ctrl-w d still opens the full message.
vim.diagnostic.config({ virtual_text = true })

-- Completion: when a server that offers completions attaches, let Neovim use it.
-- The menu itself pops up as you type because of `autocomplete` in options.lua;
-- this adds the server's suggestions to it (and applies auto-imports when you
-- pick one). Ctrl-n / Ctrl-p move through the menu, Ctrl-y picks, Ctrl-e closes.
vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('lsp-completion', { clear = true }),
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method('textDocument/completion') then
      vim.lsp.completion.enable(true, client.id, args.buf)
    end
  end,
})

-- Format on save, but only with these servers. Others (tsc, html, css, json...)
-- can format too, but in projects that use Prettier they'd reformat files in a
-- different style, so they only format when you ask: :lua vim.lsp.buf.format()
local format_on_save = {
  oxfmt = true,  -- JS/TS in vite-plus projects or projects with an oxfmt config
  gopls = true,  -- Go (gofmt style, which every Go project uses)
  lua_ls = true, -- Lua (2-space style, set in lsp/lua_ls.lua)
}

vim.api.nvim_create_autocmd('BufWritePre', {
  group = vim.api.nvim_create_augroup('format-on-save', { clear = true }),
  callback = function(args)
    -- Only format if one of the servers above is attached to this file
    local clients = vim.lsp.get_clients({ bufnr = args.buf, method = 'textDocument/formatting' })
    for _, client in ipairs(clients) do
      if format_on_save[client.name] then
        vim.lsp.buf.format({ bufnr = args.buf, id = client.id, timeout_ms = 2000 })
        return
      end
    end
  end,
})
