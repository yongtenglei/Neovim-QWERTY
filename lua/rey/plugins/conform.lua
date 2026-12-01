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

-- Old format toggles. `FormatDisable` is global; `FormatDisable!` is local to
-- the current buffer. `FormatEnable` clears both scopes.
vim.api.nvim_create_user_command("FormatDisable", function(args)
  if args.bang then
    vim.b.disable_autoformat = true
  else
    vim.g.disable_autoformat = true
  end
end, { desc = "Disable format on save", bang = true })

vim.api.nvim_create_user_command("FormatEnable", function()
  vim.b.disable_autoformat = false
  vim.g.disable_autoformat = false
end, { desc = "Enable format on save" })
