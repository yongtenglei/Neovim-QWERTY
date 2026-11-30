-- Neovim entry point. It grows one module at a time.
-- Leader must be set before any mapping is defined (:h <Leader>).

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("rey.config.options")
require("rey.config.keymaps")
require("rey.config.autocmds")

require("rey.plugins").setup()
