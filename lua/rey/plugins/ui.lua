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
    lualine_x = {
      {
        "harpoon2",
        icon = "⚓:",
        indicators = { "🦡", "🦎", "🐋", "🐲" },
        active_indicators = { "[🦨]", "[🦖]", "[🐳]", "[🐉]" },
        no_harpoon = "⚓",
      },
      "diagnostics",
      "whichpy",
      "encoding",
      "fileformat",
      "filetype",
    },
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

-- Buffer tabs. Old config's options, minus the NvimTree offset.
require("bufferline").setup({
  options = {
    numbers = "none",
    modified_icon = "✥",
    buffer_close_icon = "󰅖",
    close_icon = "",
    left_trunc_marker = "",
    right_trunc_marker = "",
    max_name_length = 14,
    max_prefix_length = 13,
    tab_size = 20,
    show_buffer_close_icons = true,
    show_buffer_icons = true,
    show_tab_indicators = true,
    diagnostics = "nvim_lsp",
    always_show_bufferline = true,
    separator_style = "thin",
  },
})

vim.opt.showtabline = 2

-- Floating filename labels in the top-right corner of each window. Hidden on
-- the cursor line via the "smart" overlap check.
require("incline").setup({
  window = {
    margin = { vertical = 0, horizontal = 1 },
    zindex = 10,
  },
  hide = {
    cursorline = "smart",
    only_win = true,
  },
  render = function(props)
    local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
    if filename == "" then
      filename = "[No Name]"
    end
    if vim.bo[props.buf].modified then
      filename = "[+] " .. filename
    end

    local icon, hl = MiniIcons.get("file", filename)
    return { { icon, group = hl }, { " " }, { filename } }
  end,
})
