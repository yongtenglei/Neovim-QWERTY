-- modes.nvim already ignores special buffers (including alpha) by buftype.
-- Keep only the stronger line blend from the old config.
require("modes").setup({
  line_opacity = 0.45,
})
