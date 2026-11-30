-- UI group: colorscheme. Kept from the old config.
require("tokyonight").setup({
  styles = {
    comments = { italic = true },
  },
})

vim.cmd.colorscheme("tokyonight-night")

-- One icon source for plugins. The mock makes require("nvim-web-devicons")
-- work, so that plugin does not need to be installed (guide §2.2).
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()
