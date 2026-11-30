-- Symbol outline. Aerial uses Treesitter first, then LSP, then the
-- markdown/man parsers; it needs one of those sources to show symbols.
require("aerial").setup({
  backends = { "treesitter", "lsp", "markdown", "man" },
})
