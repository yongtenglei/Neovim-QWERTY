-- Keymaps that require plugins. Required last by rey.plugins.setup().

local map = vim.keymap.set
local gitsigns = require("gitsigns")
local harpoon = require("harpoon")
local flash = require("flash")

-- Flash jump labels. S alone stays nvim-surround; sS is the Treesitter jump.
map({ "n", "x", "o" }, "ss", function()
  flash.jump()
end, { desc = "Flash jump" })
map({ "n", "x", "o" }, "sS", function()
  flash.treesitter()
end, { desc = "Flash Treesitter" })

-- Harpoon file marks. Jumps use the old Ctrl-level slots; add/menu moved to
-- <leader>H so <leader>h/j/k/l can navigate windows.
map("n", "<leader>Ha", function()
  harpoon:list():add()
end, { desc = "Harpoon: Add file" })
map("n", "<leader>Hm", function()
  harpoon.ui:toggle_quick_menu(harpoon:list())
end, { desc = "Harpoon: Menu" })
for index, lhs in ipairs({ "<C-h>", "<C-j>", "<C-k>", "<C-l>" }) do
  map("n", lhs, function()
    harpoon:list():select(index)
  end, { desc = "Harpoon: Select " .. index })
end
map("n", "<leader>H[", function()
  harpoon:list():prev()
end, { desc = "Harpoon: Previous file" })
map("n", "<leader>H]", function()
  harpoon:list():next()
end, { desc = "Harpoon: Next file" })

-- Hunk navigation. In diff mode use Vim's built-in ]c/[c instead.
map("n", "]c", function()
  if vim.wo.diff then
    vim.cmd.normal({ "]c", bang = true })
  else
    gitsigns.nav_hunk("next")
  end
end, { desc = "Next git hunk" })

map("n", "[c", function()
  if vim.wo.diff then
    vim.cmd.normal({ "[c", bang = true })
  else
    gitsigns.nav_hunk("prev")
  end
end, { desc = "Previous git hunk" })

-- Blame the current line (float) or the whole buffer (vertical split).
map("n", "<leader>gb", gitsigns.blame_line, { desc = "Blame line" })
map("n", "<leader>gB", gitsigns.blame, { desc = "Blame buffer" })

-- Side-by-side review workspace. history % is the current file; history is
-- the repository.
map("n", "<leader>dv", "<cmd>CodeDiff<cr>", { desc = "Open CodeDiff" })
map("n", "<leader>dh", "<cmd>CodeDiff history %<cr>", { desc = "File history" })
map("n", "<leader>dH", "<cmd>CodeDiff history<cr>", { desc = "Repository history" })

-- Copy/open a stable URL for the current line or visual range.
map({ "n", "x" }, "<leader>gy", "<cmd>GitLink<cr>", { desc = "Copy git permalink" })
map({ "n", "x" }, "<leader>gY", "<cmd>GitLink!<cr>", { desc = "Open git permalink" })

-- Stage the buffer; when nothing is left to stage, unstage it instead.
local function stage_or_unstage_buffer()
  local status = vim.b.gitsigns_status_dict
  if not status then
    return
  end
  local unstaged = (status.added or 0) + (status.changed or 0) + (status.removed or 0)
  if unstaged > 0 then
    gitsigns.stage_buffer()
  else
    gitsigns.reset_buffer_index()
  end
end

map("n", "<leader>gs", stage_or_unstage_buffer, { desc = "Stage/unstage buffer" })

-- stage_hunk() toggles: on a staged hunk it unstages it.
map("n", "<leader>gh", gitsigns.stage_hunk, { desc = "Stage/unstage hunk" })

-- reset_hunk() restores the hunk from the index, discarding unstaged changes.
map("n", "<leader>gr", gitsigns.reset_hunk, { desc = "Reset hunk" })

-- Telescope. Old <leader>fv (aerial) and <leader>fy (yank history) return
-- when those extensions are installed.
local builtin = require("telescope.builtin")

-- Aerial outline toggle and Telescope symbol picker. The picker needs an LSP
-- or Treesitter backend; markdown/man work without either.
map("n", "<leader>v", "<cmd>AerialToggle!<CR>", { desc = "Toggle aerial outline" })
map("n", "<leader>fv", "<cmd>Telescope aerial<CR>", { desc = "Find aerial symbols" })

map("n", "gb", "<cmd>BufferLinePick<CR>", { desc = "Pick buffer" })

map("n", "]t", function()
  require("todo-comments").jump_next()
end, { desc = "Next todo comment" })
map("n", "[t", function()
  require("todo-comments").jump_prev()
end, { desc = "Previous todo comment" })

map("n", "<leader>cf", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format buffer" })

map("v", "<leader>cf", function()
  require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format selection" })

map("n", "gS", "<cmd>lua MiniSplitjoin.toggle()<cr>", { desc = "Toggle split/join" })
map("n", "<leader>mm", "<cmd>lua MiniMap.toggle()<cr>", { desc = "Toggle minimap" })

map("n", "<leader>df", "<cmd>FormatDisable<cr>", { desc = "Disable format on save" })
map("n", "<leader>ef", "<cmd>FormatEnable<cr>", { desc = "Enable format on save" })

map("n", "<leader>ig", function()
  require("gitignore").generate()
end, { desc = "Generate .gitignore" })

map("n", "<leader>fh", builtin.help_tags, { desc = "Find help" })
map("n", "<leader>fk", builtin.keymaps, { desc = "Find keymaps" })
map("n", "<leader>ff", builtin.find_files, { desc = "Find files" })
map("n", "<leader>fP", "<cmd>WhichPy select<cr>", { desc = "Select Python interpreter" })
map("n", "<leader>fF", "<cmd>Telescope frecency workspace=CWD<CR>", { desc = "Find files via frecency" })
map("n", "<leader>fs", builtin.builtin, { desc = "Select Telescope picker" })
map("n", "<leader>fw", builtin.grep_string, { desc = "Grep current word" })
map("n", "<leader>fg", builtin.live_grep, { desc = "Live grep" })
map("n", "<leader>fr", builtin.resume, { desc = "Resume picker" })
map("n", "<leader>fd", builtin.diagnostics, { desc = "Diagnostics" })
map("n", "<leader>fo", builtin.oldfiles, { desc = "Recent files" })
map("n", "<leader>fb", builtin.buffers, { desc = "Buffers" })
map("n", "<leader>fy", "<cmd>Telescope yank_history<CR>", { desc = "Yank history" })
map("n", "<leader>ft", "<cmd>TodoTelescope<CR>", { desc = "Find todos" })
map("n", "<leader>-", "<cmd>Oil<CR>", { desc = "Open parent directory" })

-- Yank ring puts. p/P now use yanky instead of the default register; after a
-- put, <C-p>/<C-n> replace it with the previous/next history entry.
map({ "n", "x" }, "p", "<Plug>(YankyPutAfter)", { desc = "Put yanked text after" })
map({ "n", "x" }, "P", "<Plug>(YankyPutBefore)", { desc = "Put yanked text before" })
map({ "n", "x" }, "gp", "<Plug>(YankyGPutAfter)", { desc = "Put after and keep cursor after" })
map({ "n", "x" }, "gP", "<Plug>(YankyGPutBefore)", { desc = "Put before and keep cursor after" })
map("n", "<C-p>", "<Plug>(YankyPreviousEntry)", { desc = "Previous yank ring entry" })
map("n", "<C-n>", "<Plug>(YankyNextEntry)", { desc = "Next yank ring entry" })

map("n", "<leader>/", function()
  builtin.current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
    winblend = 10,
    previewer = false,
  }))
end, { desc = "Fuzzy search current buffer" })

map("n", "<leader>f/", function()
  builtin.live_grep({
    grep_open_files = true,
    prompt_title = "Live Grep in Open Files",
  })
end, { desc = "Live grep open files" })

map("n", "<leader>fn", function()
  builtin.find_files({ cwd = vim.fn.stdpath("config") })
end, { desc = "Find Neovim files" })

map("n", "<leader>uh", function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
end, { desc = "Toggle inlay hints" })

-- LSP keymaps attach per buffer, following the previous config.
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
  callback = function(event)
    local buf = event.buf

    -- The old config replaced these built-in LSP defaults with Telescope.
    for _, lhs in ipairs({ "grn", "gra", "gri", "grr" }) do
      pcall(vim.keymap.del, "n", lhs)
    end

    local function lsp_map(mode, lhs, rhs, desc)
      vim.keymap.set(mode, lhs, rhs, { buffer = buf, desc = "LSP: " .. desc })
    end

    lsp_map("n", "B", function()
      vim.lsp.buf.hover({
        border = "rounded",
        max_height = math.floor(vim.o.lines * 0.3),
        max_width = math.floor(vim.o.columns * 0.4),
      })
    end, "Documentation")
    lsp_map("n", "<leader>E", vim.diagnostic.open_float, "Diagnostic float")
    lsp_map("n", "<leader>rn", vim.lsp.buf.rename, "Rename")
    lsp_map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
    lsp_map("n", "gD", vim.lsp.buf.declaration, "Declaration")
    lsp_map("n", "gi", builtin.lsp_implementations, "Implementations")
    lsp_map("n", "gr", builtin.lsp_references, "References")
    lsp_map("n", "gd", builtin.lsp_definitions, "Definitions")
    lsp_map("n", "gt", builtin.lsp_type_definitions, "Type definition")
    lsp_map("n", "gO", builtin.lsp_document_symbols, "Document symbols")
    lsp_map("n", "gW", builtin.lsp_dynamic_workspace_symbols, "Workspace symbols")
  end,
})
