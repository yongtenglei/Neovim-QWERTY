-- Core keymaps without plugin dependencies.
-- Plugin-backed keymaps will live in lua/rey/plugins/keymaps.lua later.

local map = vim.keymap.set

-- <Cmd> runs the command directly instead of entering command-line mode
-- (:h <Cmd>), so it does not pollute command history.
map("n", "<leader>w", "<cmd>write<cr>", { desc = "Write buffer" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit window" })
map("n", "<leader><cr>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Agent context: copy paths with line numbers or a visual range as Markdown.
map("n", "<leader>yf", function()
  require("rey.agent").copy_relative_path()
end, { desc = "Copy relative path and line" })
map("n", "<leader>yp", function()
  require("rey.agent").copy_absolute_path()
end, { desc = "Copy absolute path and line" })
map("x", "<leader>yc", function()
  require("rey.agent").copy_codeblock()
end, { desc = "Copy selection as Markdown code block" })

map("n", "<leader>bd", function()
  require("rey.buffers").delete_current()
end, { desc = "Delete current buffer" })
map("n", "<leader>bD", function()
  require("rey.buffers").delete_hidden()
end, { desc = "Delete hidden buffers" })
map("n", "<leader>pc", function()
  require("rey.project").toggle()
end, { desc = "Toggle automatic cwd" })

-- Tradeoff: this shadows the built-in `;` (repeat last f/t search).
map("n", ";", ":", { desc = "Enter command mode" })

-- Personal motions.
map("n", "H", "0", { desc = "Start of line" })
map("n", "L", "$", { desc = "End of line" })
map({ "n", "v" }, "J", "5j", { desc = "Move 5 lines down" })
map({ "n", "v" }, "K", "5k", { desc = "Move 5 lines up" })
map("n", "=", "nzz", { desc = "Next search, centered" })
map("n", "-", "Nzz", { desc = "Previous search, centered" })

-- Line indentation without leaving Normal mode; Visual keeps the selection.
map("n", "<", "<<", { desc = "Indent line" })
map("n", ">", ">>", { desc = "Deindent line" })
map("v", "<", "<gv", { desc = "Indent selection" })
map("v", ">", ">gv", { desc = "Deindent selection" })
map("v", "<A-Down>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "<A-Up>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Personal comment and misc mappings.
local function comment_line(position)
  local lnum = vim.fn.line(".")
  local indent = vim.fn.matchstr(vim.fn.getline(lnum), "^\\s*")
  local cs = vim.bo.commentstring:gsub("%%s", "")
  if position == "above" then
    vim.api.nvim_buf_set_lines(0, lnum - 1, lnum - 1, false, { indent .. cs })
  elseif position == "below" then
    vim.api.nvim_buf_set_lines(0, lnum, lnum, false, { indent .. cs })
  else
    local line = vim.fn.getline(lnum)
    if line:find("%S") then
      vim.fn.setline(lnum, line .. " " .. cs)
    end
  end
end

map("n", "<leader>cc", "gcc", { desc = "Comment line", remap = true })
map("n", "<leader>cu", "gbc", { desc = "Comment block", remap = true })
map("n", "<leader>cO", function()
  comment_line("above")
end, { desc = "Comment above" })
map("n", "<leader>co", function()
  comment_line("below")
end, { desc = "Comment below" })
map("n", "<leader>cA", function()
  comment_line("eol")
end, { desc = "Comment end of line" })

map("n", "ZR", "<cmd>restart<cr>", { desc = "Restart Neovim" })
map("n", "<leader>sc", "<cmd>set spell!<cr>", { desc = "Toggle spell check" })
map("n", "<leader>rc", "<cmd>edit " .. vim.fn.stdpath("config") .. "/init.lua<cr>", { desc = "Edit config" })
map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Personal window, tab, and buffer management.
map("n", "sk", "<cmd>set nosplitbelow<cr><cmd>split<cr><cmd>set splitbelow<cr>", { desc = "Split above" })
map("n", "sj", "<cmd>set splitbelow<cr><cmd>split<cr>", { desc = "Split below" })
map("n", "sh", "<cmd>set nosplitright<cr><cmd>vsplit<cr><cmd>set splitright<cr>", { desc = "Split left" })
map("n", "sl", "<cmd>set splitright<cr><cmd>vsplit<cr>", { desc = "Split right" })
map("n", "srh", "<C-w>b<C-w>K", { desc = "Rotate window up" })
map("n", "srv", "<C-w>b<C-w>H", { desc = "Rotate window left" })
map("n", "<Up>", "<cmd>res +5<cr>", { desc = "Increase height" })
map("n", "<Down>", "<cmd>res -5<cr>", { desc = "Decrease height" })
map("n", "<Left>", "<cmd>vertical resize+5<cr>", { desc = "Increase width" })
map("n", "<Right>", "<cmd>vertical resize-5<cr>", { desc = "Decrease width" })
map("n", "ti", "<cmd>tabe<cr>", { desc = "New tab" })
-- `:tabnext` and `:tabprevious` wrap around at the ends; the `{count}` forms
-- (`:+tabnext`, `:-tabnext`) do not: they compute an absolute tabpage number
-- and fail with E16: Invalid range on the last and first tabpage.
map("n", "th", "<cmd>tabprevious<cr>", { desc = "Previous tab" })
map("n", "tl", "<cmd>tabnext<cr>", { desc = "Next tab" })
-- `gt`/`gT` are built-in Normal and Visual commands, not mappings, so they
-- cannot be unmapped; shadowing them with <Nop> is the only way to retire them.
-- LSP buffers keep their buffer-local `gt` (type definition), which wins.
map({ "n", "x" }, "gt", "<Nop>", { desc = "Disabled: use tl" })
map({ "n", "x" }, "gT", "<Nop>", { desc = "Disabled: use th" })
-- `:tabmove -1` and `:tabmove +1` raise E16 at the first and last tab, so stop
-- before running them; a tab cannot move past either end.
map("n", "tmh", function()
  if vim.fn.tabpagenr() > 1 then
    vim.cmd("tabmove -1")
  end
end, { desc = "Move tab left" })
map("n", "tml", function()
  if vim.fn.tabpagenr() < vim.fn.tabpagenr("$") then
    vim.cmd("tabmove +1")
  end
end, { desc = "Move tab right" })
map("n", "bh", "<cmd>bp<cr>", { desc = "Previous buffer" })
map("n", "bl", "<cmd>bn<cr>", { desc = "Next buffer" })
-- Leader-based window navigation. Harpoon's add/menu moved to <leader>H;
-- its Ctrl jumps are unchanged. This avoids terminal/yabai modifier conflicts.
map("n", "<leader>h", "<C-w>h", { desc = "Window left" })
map("n", "<leader>j", "<C-w>j", { desc = "Window down" })
map("n", "<leader>k", "<C-w>k", { desc = "Window up" })
map("n", "<leader>l", "<C-w>l", { desc = "Window right" })

map("n", "<leader>mp", "<cmd>Markview toggle<cr>", { desc = "Toggle Markdown preview" })

-- Floating terminal, available from Normal and Terminal modes.
map({ "n", "t" }, "<C-t>", function()
  require("rey.terminal").toggle()
end, { desc = "Toggle terminal" })

-- Toggle :NE without sending <Esc> into the TUI.
map({ "n", "t" }, "<C-\\><C-\\>", "<cmd>NE<cr>", { desc = "Toggle NE" })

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

-- LSP maintenance. Buffer-local LSP navigation lives in plugins/keymaps.lua.
map("n", "<leader>Li", "<cmd>checkhealth vim.lsp<cr>", { desc = "LSP info" })
map("n", "<leader>Ll", "<cmd>log lsp<cr>", { desc = "LSP log" })
map("n", "<leader>Lr", "<cmd>lsp restart<cr>", { desc = "LSP restart" })
