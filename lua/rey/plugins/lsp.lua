-- Language servers. Mason installs the executables; nvim-lspconfig supplies
-- the default server configurations; lsp/*.lua adds per-server settings.
require("mason").setup()

require("mason-tool-installer").setup({
  ensure_installed = {
    "lua-language-server",
    "gopls",
    "rust-analyzer",
    "basedpyright",
  },
  auto_update = false,
})

-- Blink extends the default client capabilities (completion, snippets, docs).
vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.enable({
  "lua_ls",
  "gopls",
  "rust_analyzer",
  "basedpyright",
})
