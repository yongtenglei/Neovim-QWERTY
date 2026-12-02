-- Paint color literals in place. LSP document colors are disabled so the
-- same value is not highlighted twice.
vim.lsp.document_color.enable(false)

require("nvim-highlight-colors").setup({
  render = "background",
  enable_hex = true,
  enable_short_hex = true,
  enable_rgb = true,
  enable_hsl = true,
  enable_hsl_without_function = true,
  enable_ansi = true,
  enable_var_usage = true,
  enable_tailwind = false,
})
