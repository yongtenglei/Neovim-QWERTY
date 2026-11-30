-- File explorer. Directories are normal buffers: edit names, then :w to apply.
require("oil").setup()

-- g? is a built-in operator prefix, so it can be swallowed by operator-pending
-- state. Provide a non-operator fallback for the same keymap help.
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("oil-keymaps", { clear = true }),
  pattern = "oil",
  callback = function(args)
    vim.keymap.set("n", "<leader>?", function()
      require("oil.actions").show_help.callback()
    end, { buffer = args.buf, desc = "Oil keymaps" })
  end,
})
