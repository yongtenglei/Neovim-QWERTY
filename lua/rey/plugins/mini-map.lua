-- Mini.map opens for normal file buffers, not for the startup dashboard.
local mini_map = require("mini.map")
mini_map.setup()

local auto_open = true

local function eligible()
  local ft = vim.bo.filetype
  return vim.bo.buftype == "" and ft ~= "alpha" and ft ~= "TelescopePrompt" and ft ~= "NvimTree" and ft ~= "oil"
end

local function maybe_open()
  if auto_open and eligible() then
    mini_map.open()
    auto_open = false
  end
end

vim.api.nvim_create_autocmd("BufEnter", {
  callback = maybe_open,
})

local function close_for_alpha()
  mini_map.close()
  auto_open = true
end

vim.api.nvim_create_autocmd("User", {
  pattern = "AlphaReady",
  callback = close_for_alpha,
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = "alpha",
  callback = close_for_alpha,
})

vim.schedule(maybe_open)
