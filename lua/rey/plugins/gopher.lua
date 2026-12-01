-- Go tooling that complements the existing gopls, conform, and nvim-lint
-- setup. gopher.nvim is not an LSP client; it wraps gomodifytags, gotests,
-- impl, iferr, json2go, and the go command itself.
require("gopher").setup({
  gotag = {
    transform = "snakecase", -- UserID -> json:"user_id"
    default_tag = "json", -- :GoTagAdd without an argument adds json
  },
})
