-- Python interpreter selection for basedpyright. The picker uses Telescope.
require("whichpy").setup({
  picker = { name = "telescope" },
  locator = {
    uv = { display_name = "uv" },
  },
})
