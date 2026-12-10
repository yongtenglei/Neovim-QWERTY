-- Keymap discovery. Groups come from descriptions set on the mappings; these
-- specs only label the prefixes.
require("which-key").setup({
  preset = "classic",
  delay = 0,
  icons = { mappings = true },
  spec = {
    { "<leader>f", group = "Find" },
    { "<leader>g", group = "Git" },
    { "<leader>c", group = "Code" },
    { "<leader>r", group = "Rename" },
    { "<leader>u", group = "UI" },
    { "<leader>t", group = "Table" },
    { "<leader>h", group = "Window" },
    { "<leader>H", group = "Harpoon" },
    { "<leader>L", group = "LSP" },
    { "<leader>m", group = "Markdown" },
    { "<leader>p", group = "Project" },
  },
})
