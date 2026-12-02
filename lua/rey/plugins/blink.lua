-- Completion. Uses blink's native snippet preset; the Rust fuzzy matcher is
-- downloaded from the release tag selected in the plugin spec.
require("blink.cmp").setup({
  keymap = {
    preset = "none",

    ["<C-l>"] = { "show", "show_documentation", "hide_documentation" },
    ["<C-e>"] = { "hide" },

    ["<Up>"] = { "select_prev", "fallback" },
    ["<Down>"] = { "select_next", "fallback" },
    ["<C-n>"] = { "select_next", "snippet_forward", "fallback_to_mappings" },
    ["<C-p>"] = { "select_prev", "snippet_backward", "fallback_to_mappings" },

    ["<C-b>"] = { "scroll_documentation_up", "fallback" },
    ["<C-f>"] = { "scroll_documentation_down", "fallback" },

    ["<Tab>"] = {
      function(cmp)
        if cmp.snippet_active() then
          return cmp.accept()
        else
          return cmp.select_and_accept()
        end
      end,
      "snippet_forward",
      "fallback",
    },
    ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },

    ["<C-k>"] = { "show_signature", "hide_signature", "fallback" },
  },

  appearance = {
    nerd_font_variant = "mono",
  },

  completion = {
    trigger = { show_in_snippet = true },
    accept = { auto_brackets = { enabled = true } },
    documentation = {
      auto_show = true,
      window = { border = "rounded" },
    },
    ghost_text = { enabled = true },
    menu = { border = "rounded" },
  },

  sources = {
    default = { "lsp", "path", "snippets", "buffer", "emoji" },
    providers = {
      emoji = {
        module = "blink-emoji",
        name = "Emoji",
        score_offset = 15,
        opts = { insert = true },
      },
    },
  },

  snippets = { preset = "default" },

  signature = {
    enabled = true,
    window = { border = "rounded" },
  },

  fuzzy = { implementation = "prefer_rust_with_warning" },
})
