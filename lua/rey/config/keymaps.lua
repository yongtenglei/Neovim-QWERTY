-- Core keymaps without plugin dependencies.
-- Plugin-backed keymaps will live in lua/rey/plugins/keymaps.lua later.

local map = vim.keymap.set

-- <Cmd> runs the command directly instead of entering command-line mode
-- (:h <Cmd>), so it does not pollute command history.
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Write buffer" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit window" })
map("n", "<leader><cr>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Tradeoff: this shadows the built-in `;` (repeat last f/t search).
map("n", ";", ":", { desc = "Enter command mode" })

-- Floating terminal, available from Normal and Terminal modes.
map({ "n", "t" }, "<C-t>", function()
  require("rey.terminal").toggle()
end, { desc = "Toggle terminal" })

-- Lazygit in the same floating terminal helper, keyed by command.
-- It needs the full panel height, so use 95% of the screen.
map("n", "<leader>gg", function()
  require("rey.terminal").toggle("lazygit", { width = 0.95, height = 0.95 })
end, { desc = "Toggle lazygit" })

-- Incremental selection in Visual mode. Neovim 0.12 uses Treesitter nodes and
-- falls back to LSP selection ranges when the buffer has no parser.
local function select_scope(target)
  if vim.treesitter.get_parser(0, nil, { error = false }) then
    vim.treesitter.select(target, vim.v.count1)
  elseif target == "parent" then
    vim.lsp.buf.selection_range(vim.v.count1)
  else
    vim.lsp.buf.selection_range(-vim.v.count1)
  end
end

map({ "n", "x" }, "<CR>", function()
  select_scope("parent")
end, { desc = "Expand selection" })
map({ "n", "x" }, "<BS>", function()
  select_scope("child")
end, { desc = "Shrink selection" })
