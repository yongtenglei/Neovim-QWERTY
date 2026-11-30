-- UI group: colorscheme. Kept from the old config.
require("tokyonight").setup({
  styles = {
    comments = { italic = true },
  },
})

vim.cmd.colorscheme("tokyonight-night")
