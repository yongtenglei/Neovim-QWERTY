-- Agent context helpers: copy a path with its line, or a visual selection as
-- a Markdown code block. These do not require any plugin.

local M = {}

local root_markers = { ".git", "lua", "package.json", "Makefile", "Cargo.toml", "go.mod", "pyproject.toml" }

local function project_root()
  local name = vim.api.nvim_buf_get_name(0)
  local start = name ~= "" and vim.fs.dirname(name) or vim.uv.cwd() or vim.fn.getcwd()
  local found = vim.fs.find(root_markers, { path = start, upward = true })[1]
  return found and vim.fs.dirname(found) or vim.uv.cwd() or vim.fn.getcwd()
end

local function copy(text)
  vim.fn.setreg("+", text)
  vim.notify("Copied: " .. text, vim.log.levels.INFO)
end

function M.copy_relative_path()
  local path = vim.fn.expand("%:.")
  if path == "" then
    vim.notify("Buffer has no file name", vim.log.levels.WARN)
    return
  end
  copy(path .. "#L" .. vim.fn.line("."))
end

function M.copy_absolute_path()
  local path = vim.fn.expand("%:p")
  if path == "" then
    vim.notify("Buffer has no file name", vim.log.levels.WARN)
    return
  end
  copy(path .. "#L" .. vim.fn.line("."))
end

local language_names = {
  typescriptreact = "tsx",
  javascriptreact = "jsx",
  typescript = "ts",
  javascript = "js",
}

function M.copy_codeblock()
  local start_line = vim.fn.line("'<")
  local end_line = vim.fn.line("'>")
  local filepath = vim.api.nvim_buf_get_name(0)
  if filepath == "" then
    vim.notify("Buffer has no file name", vim.log.levels.WARN)
    return
  end
  if start_line == 0 or end_line == 0 then
    vim.notify("Select lines in Visual mode first", vim.log.levels.WARN)
    return
  end

  local root = project_root()
  local relative = filepath:sub(#root + 2)
  local lang = language_names[vim.bo.filetype] or vim.bo.filetype
  local lines = vim.api.nvim_buf_get_lines(0, start_line - 1, end_line, false)
  local result = {
    "```" .. lang .. ' filename="' .. relative .. '" line=' .. start_line,
  }
  vim.list_extend(result, lines)
  result[#result + 1] = "```"
  copy(table.concat(result, "\n"))
end

return M
