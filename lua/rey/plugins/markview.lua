-- Inline Markdown preview. Treesitter still owns the source highlighting;
-- Markview renders the preview with extmarks on top.
require("markview").setup({
  preview = {
    icon_provider = "mini",
    map_gx = false, -- vim-markdown already owns gx in Markdown buffers
  },
})
