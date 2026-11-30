-- Floating terminal without a plugin. Uses jobstart({ term = true }) because
-- termopen() is deprecated (:h deprecated.txt, "termopen()").
local M = {}

local state = { buf = nil, win = nil }

local function win_valid()
  return state.win and vim.api.nvim_win_is_valid(state.win)
end

local function buf_valid()
  return state.buf and vim.api.nvim_buf_is_valid(state.buf)
end

local function hide()
  if win_valid() then
    vim.api.nvim_win_hide(state.win)
  end
  state.win = nil
end

function M.toggle()
  if win_valid() then
    hide()
    return
  end

  if not buf_valid() then
    state.buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_create_autocmd("TermClose", {
      buffer = state.buf,
      once = true,
      callback = function()
        hide()
        state.buf = nil
      end,
    })
    vim.api.nvim_buf_call(state.buf, function()
      if vim.fn.jobstart(vim.o.shell, { term = true }) <= 0 then
        vim.api.nvim_buf_delete(state.buf, { force = true })
        state.buf = nil
      end
    end)
  end

  if not buf_valid() then
    return
  end

  local width = math.min(math.max(20, math.floor(vim.o.columns * 0.8)), vim.o.columns - 2)
  local height = math.min(20, math.max(5, vim.o.lines - 2))
  state.win = vim.api.nvim_open_win(state.buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    style = "minimal",
    border = "rounded",
  })
  vim.wo[state.win].winblend = 3
  vim.cmd("startinsert")
end

return M
