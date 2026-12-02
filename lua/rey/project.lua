-- Project root detection and automatic cwd switching.
-- This intentionally keeps only the cwd behavior from project.nvim.

local M = {}

-- Prefer a VCS root; the remaining markers cover common project layouts.
local vcs_markers = { ".git", ".hg", ".svn" }
local root_markers = {
  "pyproject.toml",
  "package.json",
  "Cargo.toml",
  "go.mod",
  "Makefile",
  "CMakeLists.txt",
  "pom.xml",
  "build.gradle",
  "build.gradle.kts",
  "deno.json",
  "tsconfig.json",
  "stylua.toml",
  ".stylua.toml",
}

local excluded_ft = {
  [""] = true,
  alpha = true,
  checkhealth = true,
  fzf = true,
  help = true,
  lazy = true,
  minimap = true,
  notify = true,
  NvimTree = true,
  oil = true,
  packer = true,
  qf = true,
  TelescopePrompt = true,
  TelescopeResults = true,
}

local function normal_buffer(buf)
  return vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= "" and not excluded_ft[vim.bo[buf].filetype]
end

local function lsp_root(buf)
  for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf })) do
    local root = client.config and client.config.root_dir
    if root and root ~= "" then
      return root
    end
  end
end

function M.root(buf)
  return vim.fs.root(buf, vcs_markers) or vim.fs.root(buf, root_markers) or lsp_root(buf)
end

function M.change(buf)
  if vim.g.auto_cwd == false or not normal_buffer(buf) then
    return
  end

  local root = M.root(buf)
  local cwd = vim.uv.cwd() or vim.fn.getcwd()
  if root and root ~= cwd then
    local ok, err = pcall(vim.cmd, "cd " .. vim.fn.fnameescape(root))
    if not ok then
      vim.notify("auto cwd: " .. tostring(err), vim.log.levels.WARN)
    end
  end
end

function M.toggle()
  vim.g.auto_cwd = not (vim.g.auto_cwd ~= false)
  if vim.g.auto_cwd then
    M.change(vim.api.nvim_get_current_buf())
    vim.notify("Automatic cwd enabled", vim.log.levels.INFO)
  else
    vim.notify("Automatic cwd disabled", vim.log.levels.INFO)
  end
end

function M.setup()
  if vim.g.auto_cwd == nil then
    vim.g.auto_cwd = true
  end

  local group = vim.api.nvim_create_augroup("project-cwd", { clear = true })
  vim.api.nvim_create_autocmd("BufEnter", {
    group = group,
    callback = function(args)
      M.change(args.buf)
    end,
  })
  vim.api.nvim_create_autocmd("LspAttach", {
    group = group,
    callback = function(args)
      M.change(args.buf)
    end,
  })
end

return M
