-- Autocmds with no plugin dependency.

-- Flash yanked text. Defaults: IncSearch highlight, 150 ms, visual yanks
-- included, macro execution excluded (:h vim.hl.on_yank()).
vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("yank-highlight", { clear = true }),
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Highlight the cursor line only in the active window.
-- 'cursorline' is window-local (:h 'cursorline'); the global value in
-- options.lua is the default for new windows.
local cursorline_group = vim.api.nvim_create_augroup("cursorline-active", { clear = true })
vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter" }, {
  group = cursorline_group,
  callback = function()
    vim.wo.cursorline = true
  end,
})
vim.api.nvim_create_autocmd("WinLeave", {
  group = cursorline_group,
  callback = function()
    vim.wo.cursorline = false
  end,
})

-- Restore the cursor to the last known position.
-- The documented pattern waits for FileType, because the filetype is not set
-- yet at BufReadPost (:h last-position-jump, usr_05.txt:122).
vim.api.nvim_create_autocmd("BufReadPre", {
  group = vim.api.nvim_create_augroup("last-position", { clear = true }),
  callback = function(args)
    vim.api.nvim_create_autocmd("FileType", {
      buffer = args.buf,
      once = true,
      callback = function()
        local buf = args.buf
        local ft = vim.bo[buf].filetype
        if vim.bo[buf].buftype ~= "" or vim.wo.diff then
          return
        end
        if ft:match("commit") or ft == "gitrebase" or ft == "xxd" then
          return
        end
        local mark = vim.api.nvim_buf_get_mark(buf, '"')
        if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(buf) then
          pcall(vim.api.nvim_win_set_cursor, 0, mark)
          vim.cmd("normal! zv")
        end
      end,
    })
  end,
})

require("rey.project").setup()

-- Trim trailing whitespace on save. Markdown and prose formats keep trailing
-- spaces because they can be meaningful.
local trim_skip = {
  mail = true,
  markdown = true,
  gitcommit = true,
  text = true,
  help = true,
  [""] = true,
}

local function trim_trailing_whitespace()
  local view = vim.fn.winsaveview()
  vim.cmd([[keeppatterns %s/\s\+$//e]])
  vim.fn.winrestview(view)
end

vim.api.nvim_create_user_command("TrimWhitespace", trim_trailing_whitespace, {})

vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("trim-whitespace", { clear = true }),
  callback = function()
    if vim.bo.modifiable and vim.bo.buftype == "" and not vim.bo.binary and not trim_skip[vim.bo.filetype] then
      trim_trailing_whitespace()
    end
  end,
})
