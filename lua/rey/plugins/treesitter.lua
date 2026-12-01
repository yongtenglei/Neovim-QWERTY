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

-- Pin the enclosing function/class header above the window when it scrolls
-- out of view. Values below are the old config's choices; most are defaults.
require("treesitter-context").setup({
  enable = true,
  max_lines = 0, -- 0 = no limit; a positive number caps the context height
  min_window_height = 0, -- 0 = always show; hides context in shorter windows
  line_numbers = true, -- context gutter; follows statuscolumn/relativenumber
  multiline_threshold = 20, -- trim a context longer than this many lines
  trim_scope = "outer", -- discard outer contexts first when max_lines is hit
  mode = "cursor", -- compute context from the cursor; "topline" uses the top
  zindex = 20,
})

-- Alternate colors for matching delimiters. The global strategy colors the
-- whole buffer; Vim uses the local strategy because its trees are large.
vim.g.rainbow_delimiters = {
  strategy = {
    [""] = "rainbow-delimiters.strategy.global",
    vim = "rainbow-delimiters.strategy.local",
  },
  query = {
    [""] = "rainbow-delimiters",
    lua = "rainbow-blocks", -- also color function/if/for ... end blocks
  },
  priority = {
    [""] = 110, -- between semantic tokens and Treesitter highlights
    lua = 210, -- keep delimiters visible above Lua's Treesitter highlights
  },
  highlight = {
    "RainbowDelimiterRed",
    "RainbowDelimiterYellow",
    "RainbowDelimiterBlue",
    "RainbowDelimiterOrange",
    "RainbowDelimiterGreen",
    "RainbowDelimiterViolet",
    "RainbowDelimiterCyan",
  },
}

-- Close and rename paired HTML/JSX tags using Treesitter. The plugin only
-- attaches to filetypes with a parser and a supported tag query.
require("nvim-ts-autotag").setup({
  opts = {
    enable_close = true, -- typing ">" after <div adds </div>
    enable_rename = true, -- changing <div> also changes </div>
    enable_close_on_slash = false, -- don't expand a bare </ automatically
  },
})

return M
