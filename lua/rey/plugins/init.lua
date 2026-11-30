-- Plugin registry. Each entry is a vim.pack.Spec (:h vim.pack.Spec).
-- Plugins install into stdpath("data")/site/pack/core/opt; resolved revisions
-- are recorded in stdpath("config")/nvim-pack-lock.json (tracked in git).

local M = {}

M.specs = {
  -- Old config's colorscheme, kept as the first plugin.
  { src = "https://github.com/folke/tokyonight.nvim" },
  -- One icon source; also mocks nvim-web-devicons for other plugins.
  { src = "https://github.com/nvim-mini/mini.icons" },
  { src = "https://github.com/nvim-lualine/lualine.nvim" },
  { src = "https://github.com/lewis6991/gitsigns.nvim" },
  { src = "https://github.com/stevearc/aerial.nvim" },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/nvim-telescope/telescope.nvim" },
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
  if ev.data.spec.name ~= "telescope-fzf-native.nvim" then
    return
  end
  if ev.data.kind ~= "install" and ev.data.kind ~= "update" then
    return
  end

  local result = vim.system({ "make" }, { cwd = ev.data.path }):wait()
  if result.code ~= 0 then
    vim.notify("telescope-fzf-native build failed:\n" .. (result.stderr or ""), vim.log.levels.ERROR)
  end
end

vim.api.nvim_create_autocmd("PackChanged", { callback = on_pack_changed })

function M.setup()
  -- confirm = false: install without the interactive prompt. The spec list is
  -- part of the config, so it is already reviewed.
  vim.pack.add(M.specs, { confirm = false })

  -- Group configs run after add() so require() can find the plugins.
  require("rey.plugins.ui")
  require("rey.plugins.git")
  require("rey.plugins.aerial")
  require("rey.plugins.telescope")

  -- Plugin-backed keymaps go last.
  require("rey.plugins.keymaps")
end

return M
