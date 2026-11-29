return {
  {
    "DrKJeff16/project.nvim",
    opts = {
      patterns = { "go.mod", "go.work", "Cargo.toml", "package.json" },
    },
  },
  -- Require fcitx-remote or fcitx5-remote
  -- { "h-hg/fcitx.nvim" },
  {
    -- should install im-select first, see
    -- https://github.com/daipeihust/im-select
    "keaising/im-select.nvim",
    config = function()
      require("im_select").setup({})
    end,
  },
  {
    "folke/flash.nvim",
    keys = {
      {
        "ss",
        mode = { "n", "x", "o" },
        function()
          require("flash").jump()
        end,
        desc = "Flash",
      },
      {
        "S",
        mode = { "n", "x", "o" },
        function()
          require("flash").treesitter()
        end,
        desc = "Flash Treesitter",
      },
    },
  },
}
