-- Core keymaps without plugin dependencies.
-- Plugin-backed keymaps will live in lua/rey/plugins/keymaps.lua later.

local map = vim.keymap.set

-- <Cmd> runs the command directly instead of entering command-line mode
-- (:h <Cmd>), so it does not pollute command history.
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Write buffer" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit window" })
map("n", "<leader><cr>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Tradeoff: this shadows the built-in `;` (repeat last f/t search).
map("n", ";", ":", { desc = "Enter command mode" })

-- Floating terminal, available from Normal and Terminal modes.
map({ "n", "t" }, "<C-t>", function()
  require("rey.terminal").toggle()
end, { desc = "Toggle terminal" })

-- Lazygit in the same floating terminal helper, keyed by command.
-- It needs the full panel height, so use 95% of the screen.
map("n", "<leader>gg", function()
  require("rey.terminal").toggle("lazygit", { width = 0.95, height = 0.95 })
end, { desc = "Toggle lazygit" })

-- Incremental selection in Normal/Visual mode. Neovim 0.12 uses Treesitter
-- nodes and falls back to LSP selection ranges only when a server supports them.
local function parser_for_buffer()
  local lang = vim.treesitter.language.get_lang(vim.bo.filetype) or vim.bo.filetype
  return vim.treesitter.get_parser(0, lang, { error = false })
end

local function lsp_selection(direction)
  local clients = vim.lsp.get_clients({ bufnr = 0, method = "textDocument/selectionRange" })
  if not clients[1] then
    return false
  end
  vim.lsp.buf.selection_range(direction)
  return true
end

local function select_scope(target)
  if parser_for_buffer() then
    vim.treesitter.select(target, vim.v.count1)
  else
    lsp_selection(target == "parent" and vim.v.count1 or -vim.v.count1)
  end
end

local function node_key(node)
  local row1, col1, row2, col2 = node:range()
  return table.concat({ node:type(), row1, col1, row2, col2 }, ":")
end

local function selected_range()
  local pos1, pos2 = vim.fn.getpos("v"), vim.fn.getpos(".")
  if pos1[2] > pos2[2] or (pos1[2] == pos2[2] and pos1[3] > pos2[3]) then
    pos1, pos2 = pos2, pos1
  end
  if pos2[3] == #vim.fn.getline(pos2[2]) + 1 then
    pos2[2], pos2[3] = pos2[2] + 1, 0
  else
    local r = vim.fn.getregionpos(pos2, pos2, { exclusive = false })
    pos2 = r[#r][2]
  end
  return { pos1[2] - 1, pos1[3] - 1, pos2[2] - 1, pos2[3] }
end

-- Tab jumps to the enclosing locals.scm scope (function, block, ...), matching
-- the old nvim-treesitter scope_incremental behavior. Fall back to one parent
-- node when the language has no locals query or no enclosing scope.
local function select_scope_node()
  local parser = parser_for_buffer()
  if not parser then
    lsp_selection(1)
    return
  end

  local query = vim.treesitter.query.get(parser:lang(), "locals")
  local range = selected_range()
  local node = query and parser:named_node_for_range(range, { ignore_injections = false })
  if not node then
    node = vim.treesitter.get_node({ bufnr = 0, pos = { range[1], range[2] } })
  end
  if not query or not node then
    vim.treesitter.select("parent", 1)
    return
  end

  local scopes = {}
  for id, scope in query:iter_captures(parser:parse()[1]:root(), 0, 0, -1) do
    if query.captures[id] == "local.scope" then
      scopes[node_key(scope)] = true
    end
  end

  local exact = vim.deep_equal(range, { node:range() })
  -- A partial selection needs one extra step to select its containing node.
  local extra = exact and 0 or 1

  if scopes[node_key(node)] then
    if exact then
      -- Already on a scope: move to the next outer scope.
      node = node:parent()
    else
      -- The selection is inside a scope node: jump to that scope.
      vim.treesitter.select("parent", 1)
      return
    end
  else
    node = node:parent()
  end

  local count = 1
  while node do
    if scopes[node_key(node)] then
      vim.treesitter.select("parent", count + extra)
      return
    end
    node, count = node:parent(), count + 1
  end

  vim.treesitter.select("parent", 1)
end

map({ "n", "x" }, "<CR>", function()
  select_scope("parent")
end, { desc = "Expand selection" })
map({ "n", "x" }, "<BS>", function()
  select_scope("child")
end, { desc = "Shrink selection" })
map("x", "<Tab>", select_scope_node, { desc = "Expand selection to scope" })
