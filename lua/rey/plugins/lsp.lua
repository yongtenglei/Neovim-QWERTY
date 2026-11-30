-- Language servers. Mason installs the executables; nvim-lspconfig supplies
-- the default server configurations; after/lsp/*.lua adds project settings.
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

vim.lsp.enable({
  "lua_ls",
  "gopls",
  "rust_analyzer",
  "basedpyright",
})
