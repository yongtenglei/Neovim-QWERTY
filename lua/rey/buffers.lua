-- Buffer management helpers.

local M = {}

local function is_special(buf)
  if vim.bo[buf].buftype ~= "" then
    return true
  end
  local ft = vim.bo[buf].filetype
  return ft == "oil" or ft == "NvimTree" or ft == "minimap" or ft == "TelescopePrompt" or ft == "help"
end

function M.delete_current()
  if vim.bo.modified then
    vim.notify("Buffer has unsaved changes", vim.log.levels.WARN)
    return
  end
  local ok, err = pcall(vim.cmd, "bdelete")
  if not ok then
    vim.notify("Could not delete buffer: " .. tostring(err), vim.log.levels.ERROR)
  end
end

function M.delete_hidden()
  local visible = {}
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    visible[vim.api.nvim_win_get_buf(win)] = true
  end

  local deleted, skipped = 0, 0
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buflisted and not visible[buf] and not is_special(buf) then
      if vim.bo[buf].modified then
        skipped = skipped + 1
      else
        vim.api.nvim_buf_delete(buf, {})
        deleted = deleted + 1
      end
    end
  end

  local message = ("Deleted %d hidden buffer%s"):format(deleted, deleted == 1 and "" or "s")
  if skipped > 0 then
    message = message .. (" (%d skipped, unsaved)"):format(skipped)
  end
  vim.notify(message, vim.log.levels.INFO)
end

return M
