-- Auto-pairs in insert and command mode; terminal mode stays untouched.
require("mini.pairs").setup({
  modes = { insert = true, command = true, terminal = false },
})
