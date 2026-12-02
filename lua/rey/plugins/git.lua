-- Git group: signs and inline blame, kept from the old config.
require("gitsigns").setup({
  signs = {
    add = { text = "+" },
    change = { text = "~" },
    delete = { text = "_" },
    topdelete = { text = "‾" },
    changedelete = { text = "~" },
  },
  current_line_blame = true,
  current_line_blame_opts = {
    virt_text = true,
    virt_text_pos = "eol",
    delay = 500,
    ignore_whitespace = false,
  },
  current_line_blame_formatter = "<author>, <author_time:%Y-%m-%d> - <summary>",
})

-- Group adjacent hunks like `git diff` and provide an inline overlay.
require("mini.diff").setup({
  view = { overlay_style = "hunk" },
  mappings = {
    goto_next = "]c",
    goto_prev = "[c",
  },
})
