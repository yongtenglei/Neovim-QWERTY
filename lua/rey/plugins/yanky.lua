-- Yank ring with persistent SQLite storage. The Telescope extension is
-- registered with the other Telescope extensions.
require("yanky").setup({
  ring = {
    storage = "sqlite",
  },
})
