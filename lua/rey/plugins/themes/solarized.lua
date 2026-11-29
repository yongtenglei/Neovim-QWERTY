return {
  "shaunsingh/solarized.nvim",
  config = function()
    local colorscheme = "solarized"
    local status_ok, _ = pcall(require, colorscheme)
    if not status_ok then
      vim.notify("colorscheme" .. colorscheme .. "not found !")
    end


    vim.g.solarized_italic_comments = true
    vim.g.solarized_italic_keywords = true
    vim.g.solarized_italic_functions = true
    vim.g.solarized_italic_variables = false
    vim.g.solarized_contrast = true
    vim.g.solarized_borders = false
    vim.g.solarized_disable_background = false

    require("solarized").set()
  end,
}
