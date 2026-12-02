-- Playful plugins: a duck and snow. Neither changes editing semantics.

vim.keymap.set("n", "<leader>dd", function()
  require("duck").hatch("🐙")
end, { desc = "Hatch duck" })
vim.keymap.set("n", "<leader>dk", function()
  require("duck").cook()
end, { desc = "Cook duck" })
vim.keymap.set("n", "<leader>sn", "<cmd>LetItSnow<CR>", { desc = "Let it snow" })

require("let-it-snow").setup({})
