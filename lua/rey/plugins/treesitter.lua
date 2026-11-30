-- Parser installation and syntax highlighting. The `main` branch installs
-- parsers with the tree-sitter CLI and lets Neovim's built-in Treesitter
-- provide highlighting and indentation.
local treesitter = require("nvim-treesitter")

local M = {}

-- Guide §4.1. Old-config-only languages (r, vue, latex, gotmpl) can be
-- appended when they are actually needed.
M.parsers = {
  "astro",
  "bash",
  "c",
  "cmake",
  "cpp",
  "css",
  "diff",
  "fish",
  "gitignore",
  "go",
  "graphql",
  "html",
  "http",
  "java",
  "javascript",
  "jsdoc",
  "json",
  "lua",
  "luadoc",
  "luap",
  "markdown",
  "markdown_inline",
  "php",
  "printf",
  "python",
  "query",
  "regex",
  "rust",
  "scss",
  "sql",
  "svelte",
  "toml",
  "tsx",
  "typescript",
  "vim",
  "vimdoc",
  "xml",
  "yaml",
}

if vim.fn.executable("tree-sitter") == 1 then
  treesitter.install(M.parsers)
else
  vim.notify("nvim-treesitter: tree-sitter CLI not found; parsers were not installed", vim.log.levels.WARN)
end

-- Start highlighting and Treesitter indentation when a parser exists.
local group = vim.api.nvim_create_augroup("treesitter", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(ev)
    if not pcall(vim.treesitter.start, ev.buf) then
      return
    end
    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
  end,
})

return M
