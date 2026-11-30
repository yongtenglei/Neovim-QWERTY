-- Linting. Linters run on enter, after writes, and after leaving insert mode.
local lint = require("lint")

lint.linters_by_ft = {
  python = { "ruff", "bandit", "mypy" },
  markdown = { "markdownlint" },
  javascript = { "eslint_d" },
  html = { "eslint_d" },
  css = { "stylelint" },
  json = { "jsonlint" },
  dockerfile = { "hadolint" },
  text = { "vale" },
}

local group = vim.api.nvim_create_augroup("lint", { clear = true })
vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
  group = group,
  callback = function()
    if vim.bo.modifiable then
      lint.try_lint()
    end
  end,
})
