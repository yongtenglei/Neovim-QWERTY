-- Python interpreter selection for basedpyright and optional DAP. The picker
-- uses Telescope; DAP integration is available but not configured here.
require("whichpy").setup({
  picker = { name = "telescope" },
  locator = {
    uv = { display_name = "uv" },
  },
})
