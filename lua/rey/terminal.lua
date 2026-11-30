-- Floating terminals without a plugin. Uses jobstart({ term = true }) because
-- termopen() is deprecated (:h deprecated.txt, "termopen()").
local M = {}

-- One terminal per command: vim.o.shell for <C-t>, "lazygit" for <leader>gg.
local terminals = {}

local function win_valid(term)
  return term.win and vim.api.nvim_win_is_valid(term.win)
end

local function buf_valid(term)
  return term.buf and vim.api.nvim_buf_is_valid(term.buf)
end

local function hide(term)
  if win_valid(term) then
    vim.api.nvim_win_hide(term.win)
  end
  term.win = nil
end

-- <= 1 means a fraction of the screen; > 1 means absolute cells.
local function size(value, total)
  if value <= 1 then
    return math.floor(total * value)
  end
  return math.floor(value)
end

function M.toggle(cmd, opts)
  cmd = cmd or vim.o.shell
  opts = opts or {}
  local term = terminals[cmd]
  if not term then
    term = {}
    terminals[cmd] = term
  end

  if win_valid(term) then
    hide(term)
    return
  end

  if not buf_valid(term) then
    term.buf = vim.api.nvim_create_buf(false, true)
    vim.api.nvim_create_autocmd("TermClose", {
      buffer = term.buf,
      once = true,
      callback = function()
        hide(term)
        if terminals[cmd] == term then
          terminals[cmd] = nil
        end
        local buf = term.buf
        term.buf = nil
        vim.schedule(function()
          if buf and vim.api.nvim_buf_is_valid(buf) then
            pcall(vim.api.nvim_buf_delete, buf, { force = true })
          end
        end)
      end,
    })
    vim.api.nvim_buf_call(term.buf, function()
      if vim.fn.jobstart(cmd, { term = true }) <= 0 then
        vim.api.nvim_buf_delete(term.buf, { force = true })
        term.buf = nil
        terminals[cmd] = nil
      end
    end)
  end

  if not buf_valid(term) then
    return
  end

  local width = math.min(math.max(20, size(opts.width or 0.8, vim.o.columns)), vim.o.columns - 2)
  local height = math.min(math.max(5, size(opts.height or 20, vim.o.lines)), vim.o.lines - 2)
  term.win = vim.api.nvim_open_win(term.buf, true, {
    relative = "editor",
    width = width,
    height = height,
    row = math.floor((vim.o.lines - height) / 2),
    col = math.floor((vim.o.columns - width) / 2),
    style = "minimal",
    border = "rounded",
  })
  vim.wo[term.win].winblend = 3
  vim.cmd("startinsert")
end

return M
