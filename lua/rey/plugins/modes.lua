-- modes.nvim uses its default colors and cursor/line toggles. Keep only the
-- stronger blend from the old config and the dashboard exclusion.
require("modes").setup({
  line_opacity = 0.45,
  ignore = { "NvimTree", "TelescopePrompt", "alpha" },
})
