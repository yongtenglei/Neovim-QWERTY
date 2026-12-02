-- Neovim entry point. It grows one module at a time.
-- Leader must be set before any mapping is defined (:h <Leader>).

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- nvim-tree owns directory browsing; disable netrw before plugins load.
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("rey.config.options")
require("rey.config.keymaps")
require("rey.config.autocmds")

require("rey.plugins").setup()
