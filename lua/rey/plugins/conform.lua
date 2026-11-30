-- Formatting. Conform formats the buffer on save and on demand; LSP
-- formatting is only a fallback for filetypes without a configured formatter.
require("conform").setup({
  formatters_by_ft = {
    lua = { "stylua" },
    python = { "ruff_organize_imports", "ruff_fix", "ruff_format" },
    go = { "gofumpt", "goimports", "golines" },
    markdown = { "mdformat" },
    javascript = { "prettier" },
    html = { "prettier" },
    css = { "prettier" },
    sh = { "shfmt" },
    yaml = { "yamlfmt" },
    json = { "jq" },
    sql = { "sql_formatter" },
    erlang = { "erlfmt" },
  },

  formatters = {
    golines = {
      prepend_args = { "--max-len=120" },
    },
  },

  format_on_save = function(bufnr)
    if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
      return
    end
    return { timeout_ms = 5000, lsp_format = "never" }
  end,
})
