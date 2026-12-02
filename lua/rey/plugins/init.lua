-- Plugin registry. Each entry is a vim.pack.Spec (:h vim.pack.Spec).
-- Plugins install into stdpath("data")/site/pack/core/opt; resolved revisions
-- are recorded in stdpath("config")/nvim-pack-lock.json (tracked in git).

local M = {}

-- vim-visual-multi reads these mappings when the plugin loads, so they must be
-- set before vim.pack.add(). Ctrl-d replaces its default Ctrl-n.
vim.g.VM_maps = {
  ["Find Under"] = "<C-d>",
  ["Find Subword Under"] = "<C-d>",
  ["Add Cursor Down"] = "<C-Down>",
  ["Add Cursor Up"] = "<C-Up>",
}

M.specs = {
  -- Old config's colorscheme, kept as the first plugin.
  { src = "https://github.com/folke/tokyonight.nvim" },
  { src = "https://github.com/goolord/alpha-nvim" },
  -- One icon source; also mocks nvim-web-devicons for other plugins.
  { src = "https://github.com/nvim-mini/mini.icons" },
  { src = "https://github.com/nvim-mini/mini.pairs" },
  { src = "https://github.com/nvim-mini/mini.splitjoin" },
  { src = "https://github.com/nvim-mini/mini.map" },
  { src = "https://github.com/mg979/vim-visual-multi" },
  {
    src = "https://github.com/lukas-reineke/indent-blankline.nvim",
    version = vim.version.range("^3"),
  },
  { src = "https://github.com/NMAC427/guess-indent.nvim" },
  { src = "https://github.com/rachartier/tiny-cmdline.nvim" },
  {
    src = "https://github.com/kylechui/nvim-surround",
    version = vim.version.range("^4"),
  },
  { src = "https://github.com/nvim-lualine/lualine.nvim" },
  { src = "https://github.com/letieu/harpoon-lualine" },
  { src = "https://github.com/mvllow/modes.nvim" },
  { src = "https://github.com/Wansmer/symbol-usage.nvim" },
  { src = "https://github.com/akinsho/bufferline.nvim" },
  { src = "https://github.com/b0o/incline.nvim" },
  {
    src = "https://github.com/folke/which-key.nvim",
    version = vim.version.range("^3"),
  },
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
  { src = "https://github.com/esmuellert/codediff.nvim" },
  { src = "https://github.com/linrongbin16/gitlinker.nvim" },
  { src = "https://github.com/brenoprata10/nvim-highlight-colors" },
  { src = "https://github.com/folke/flash.nvim" },
  {
    src = "https://github.com/ThePrimeagen/harpoon",
    version = "harpoon2",
  },
  { src = "https://github.com/stevearc/aerial.nvim" },
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = "main",
  },
  { src = "https://github.com/nvim-treesitter/nvim-treesitter-context" },
  { src = "https://github.com/HiPhish/rainbow-delimiters.nvim" },
  { src = "https://github.com/windwp/nvim-ts-autotag" },
  { src = "https://github.com/dhruvasagar/vim-table-mode" },
  { src = "https://github.com/godlygeek/tabular" },
  { src = "https://github.com/preservim/vim-markdown" },
  { src = "https://github.com/OXY2DEV/markview.nvim" },
  {
    src = "https://github.com/folke/todo-comments.nvim",
    version = vim.version.range("^1"),
  },
  { src = "https://github.com/mason-org/mason.nvim" },
  { src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
  {
    src = "https://github.com/saghen/blink.cmp",
    version = vim.version.range("^1"),
  },
  { src = "https://github.com/moyiz/blink-emoji.nvim" },
  { src = "https://github.com/rafamadriz/friendly-snippets" },
  { src = "https://github.com/stevearc/conform.nvim" },
  { src = "https://github.com/mfussenegger/nvim-lint" },
  { src = "https://github.com/gbprod/yanky.nvim" },
  { src = "https://github.com/kkharji/sqlite.lua" },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
  { src = "https://github.com/wintermute-cell/gitignore.nvim" },
  { src = "https://github.com/neolooong/whichpy.nvim" },
  { src = "https://github.com/keaising/im-select.nvim" },
  { src = "https://github.com/nvim-tree/nvim-tree.lua" },
  { src = "https://github.com/stevearc/oil.nvim" },
  { src = "https://github.com/tamton-aquib/duck.nvim" },
  { src = "https://github.com/marcussimonsen/let-it-snow.nvim" },
  { src = "https://github.com/nvim-telescope/telescope-fzf-native.nvim" },
  {
    src = "https://github.com/nvim-telescope/telescope-frecency.nvim",
    -- Track master for the v2 database and exponential-decay algorithm.
    -- The lockfile pins the exact revision for reproducibility.
  },
}

-- Build native plugins after install or update. This must be registered
-- before vim.pack.add(), otherwise the first install would skip the build.
-- :h PackChanged
local function on_pack_changed(ev)
  local name, kind = ev.data.spec.name, ev.data.kind

  if name == "telescope-fzf-native.nvim" then
    if kind ~= "install" and kind ~= "update" then
      return
    end
    local result = vim.system({ "make" }, { cwd = ev.data.path }):wait()
    if result.code ~= 0 then
      vim.notify("telescope-fzf-native build failed:\n" .. (result.stderr or ""), vim.log.levels.ERROR)
    end
    return
  end

  -- Parser revisions are tied to the plugin revision. During PackChanged the
  -- plugin may not be loaded yet, so defer the command.
  if name == "nvim-treesitter" and kind == "update" then
    vim.schedule(function()
      local ok, err = pcall(vim.cmd, "TSUpdate")
      if not ok then
        vim.notify("nvim-treesitter: TSUpdate failed: " .. tostring(err), vim.log.levels.WARN)
      end
    end)
  end
end

vim.api.nvim_create_autocmd("PackChanged", { callback = on_pack_changed })

function M.setup()
  -- confirm = false: install without the interactive prompt. The spec list is
  -- part of the config, so it is already reviewed.
  vim.pack.add(M.specs, { confirm = false })

  -- Group configs run after add() so require() can find the plugins.
  require("rey.plugins.ui")
  require("rey.plugins.dashboard")
  require("rey.plugins.modes")
  require("rey.plugins.symbol-usage")
  require("rey.plugins.mini-pairs")
  require("rey.plugins.mini-splitjoin")
  require("rey.plugins.mini-map")
  require("rey.plugins.indent")
  require("rey.plugins.guess-indent")
  require("rey.plugins.nvim-surround")
  require("rey.plugins.git")
  require("rey.plugins.harpoon")
  require("rey.plugins.flash")
  require("rey.plugins.treesitter")
  require("rey.plugins.markdown")
  require("rey.plugins.markview")
  require("rey.plugins.todo-comments")
  require("rey.plugins.aerial")
  require("rey.plugins.telescope")
  require("rey.plugins.blink")
  require("rey.plugins.lsp")
  require("rey.plugins.whichpy")
  require("rey.plugins.yanky")
  require("rey.plugins.oil")
  require("rey.plugins.tree")
  require("rey.plugins.colors")
  require("rey.plugins.conform")
  require("rey.plugins.lint")
  require("rey.plugins.diagnostics")
  require("rey.plugins.which-key")
  require("rey.plugins.tiny-cmdline")
  require("rey.plugins.im-select")
  require("rey.plugins.just-for-fun")

  -- Plugin-backed keymaps go last.
  require("rey.plugins.keymaps")
end

return M
