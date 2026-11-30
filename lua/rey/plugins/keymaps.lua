-- Keymaps that require plugins. Required last by rey.plugins.setup().

local map = vim.keymap.set
local gitsigns = require("gitsigns")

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
