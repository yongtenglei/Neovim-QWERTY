-- Detect the indentation style used by each opened file. This overrides the
-- global 2-space defaults per buffer; .editorconfig still wins.
require("guess-indent").setup({
  auto_cmd = true,
  override_editorconfig = false,
})
