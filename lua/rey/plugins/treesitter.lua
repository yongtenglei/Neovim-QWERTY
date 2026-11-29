local ensure_installed = {
  "bash",
  "c",
  "diff",
  "lua",
  "luadoc",
  "query",
  "rust",
  "cmake",
  "python",
  "cpp",
  "css",
  "gitignore",
  "go",
  "gomod",
  "gosum",
  "gowork",
  "comment",
  "gotmpl",
  "html",
  "json",
  "latex",
  "make",
  "markdown",
  "markdown_inline",
  "r",
  "sql",
  "toml",
  "vim",
  "vue",
  "vimdoc",
  "yaml",
  "javascript",
  "regex",
  "http",
}

return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = function()
      if vim.fn.executable("tree-sitter") == 1 then
        vim.cmd("TSUpdate")
      end
    end,
    config = function()
      local treesitter = require("nvim-treesitter")
      treesitter.setup()
      if vim.fn.executable("tree-sitter") == 1 then
        treesitter.install(ensure_installed)
      end

      local group = vim.api.nvim_create_augroup("rey_treesitter", { clear = true })
      vim.api.nvim_create_autocmd("FileType", {
        group = group,
        callback = function(args)
          if not pcall(vim.treesitter.start, args.buf) then
            return
          end
          if vim.bo[args.buf].filetype ~= "ruby" then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
  {
    "nvim-treesitter/nvim-treesitter-context",
    config = function()
      require("treesitter-context").setup({
        enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
        max_lines = 0, -- How many lines the window should span. Values <= 0 mean no limit.
        min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
        line_numbers = true,
        multiline_threshold = 20, -- Maximum number of lines to show for a single context
        trim_scope = "outer", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
        mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
        -- Separator between context and content. Should be a single character string, like '-'.
        -- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
        separator = nil,
        zindex = 20, -- The Z-index of the context window
        on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
      })
    end,
    dependencies = {
      { "nvim-treesitter/nvim-treesitter", branch = "main" },
    },
  },
  {
    "HiPhish/rainbow-delimiters.nvim",
    config = function()
      local rainbow_delimiters = require("rainbow-delimiters")

      vim.g.rainbow_delimiters = {
        blacklist = { "minimap" },
        strategy = {
          [""] = rainbow_delimiters.strategy["global"],
          vim = rainbow_delimiters.strategy["local"],
        },

        query = {
          [""] = "rainbow-delimiters",
          lua = "rainbow-blocks",
        },

        priority = {
          [""] = 110,
          lua = 210,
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
    end,
  },
  {
    "windwp/nvim-ts-autotag",
    config = function()
      require("nvim-ts-autotag").setup()
    end,
  },
}
