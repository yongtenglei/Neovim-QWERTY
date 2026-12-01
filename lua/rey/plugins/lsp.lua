-- Language servers. Mason installs the executables; nvim-lspconfig supplies
-- the default server configurations; lsp/*.lua adds per-server settings.
require("mason").setup()

require("mason-tool-installer").setup({
  ensure_installed = {
    "lua-language-server",
    "gopls",
    "rust-analyzer",
    "basedpyright",

    -- Formatters and linters used by conform and nvim-lint.
    "stylua",
    "gofumpt",
    "goimports",
    "golines",
    "mdformat",
    "shfmt",
    "yamlfmt",
    "jq",
    "prettier",
    "sql-formatter",
    "ruff",
    "bandit",
    "mypy",
    "markdownlint",
    "eslint_d",
    "stylelint",
    "jsonlint",
    "hadolint",
    "vale",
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

-- Servers only send inlay hints when they are enabled. gopls, basedpyright,
-- and rust-analyzer already request specific hints in lsp/*.lua.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-inlay-hints", { clear = true }),
  callback = function(args)
    vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
  end,
})
