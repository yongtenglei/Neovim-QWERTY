-- Cursorline, number, and sign-column colors follow the current mode.
require("modes").setup({
  colors = {
    bg = "",
    copy = "#f5c359",
    delete = "#c75c6a",
    change = "#c75c6a",
    format = "#c79585",
    insert = "#78ccc5",
    replace = "#245361",
    visual = "#9745be",
  },
  line_opacity = 0.45,
  set_cursor = true,
  set_cursorline = true,
  set_number = true,
  set_signcolumn = true,
  ignore = { "NvimTree", "TelescopePrompt", "alpha" },
})
