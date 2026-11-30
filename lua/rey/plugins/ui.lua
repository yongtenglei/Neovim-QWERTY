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

-- Statusline. theme = "auto" picks the tokyonight variant; separators are
-- empty like the old config. diff/harpoon/whichpy components wait for their
-- plugins; extensions are added with the plugins they integrate.
require("lualine").setup({
  options = {
    theme = "auto",
    icons_enabled = true,
    component_separators = { left = "", right = "" },
    section_separators = { left = "", right = "" },
    always_divide_middle = true,
  },
  sections = {
    lualine_a = { "mode" },
    lualine_b = { "branch", "diff" },
    lualine_c = { { "filename", path = 3 } },
    lualine_x = { "diagnostics", "encoding", "fileformat", "filetype" },
    lualine_y = { "progress" },
    lualine_z = { "location" },
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = { "filename" },
    lualine_x = { "location" },
    lualine_y = {},
    lualine_z = {},
  },
})
