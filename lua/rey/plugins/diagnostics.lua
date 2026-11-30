-- Diagnostic appearance: sorted by severity, rounded floats, inline text with
-- the source only when multiple servers report, and error-only underlines.
vim.diagnostic.config({
  severity_sort = true,
  update_in_insert = false,
  underline = { severity = vim.diagnostic.severity.ERROR },
  float = { border = "rounded", source = "if_many" },
  virtual_text = { source = "if_many", spacing = 2 },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = " ",
      [vim.diagnostic.severity.WARN] = " ",
      [vim.diagnostic.severity.INFO] = " ",
      [vim.diagnostic.severity.HINT] = " ",
    },
  },
})
