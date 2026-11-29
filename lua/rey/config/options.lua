-- Start with the smallest useful set: buffer UI.
-- More options are added only when there is a concrete reason.

local opt = vim.opt

-- Absolute number on the cursor line, relative numbers on the other lines.
opt.number = true
opt.relativenumber = true

-- Always reserve the sign column, so text does not shift when signs appear.
opt.signcolumn = "yes"
