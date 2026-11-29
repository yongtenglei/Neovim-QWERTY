return {
  {
    "mfussenegger/nvim-lint",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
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

      local lint_augroup = vim.api.nvim_create_augroup("lint", { clear = true })
      vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
        group = lint_augroup,
        callback = function()
          if vim.bo.modifiable then
            lint.try_lint()
          end
        end,
      })
    end,
  },
}
