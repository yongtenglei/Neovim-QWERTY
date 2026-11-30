-- Floating command line through Neovim 0.12 ui2. The blink adapter keeps its
-- completion menu aligned with the relocated cmdline window.
require("tiny-cmdline").setup({
  position = { y = "20%" },
  on_reposition = require("tiny-cmdline").adapters.blink,
})
