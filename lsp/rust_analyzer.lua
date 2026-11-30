return {
  filetypes = { "rust" },
  cmd = { "rust-analyzer" },
  settings = {
    ["rust-analyzer"] = {
      check = { command = "clippy", features = "all" },
      imports = {
        granularity = { group = "module" },
        prefix = "self",
      },
      diagnostics = {
        enable = true,
        experimental = { enable = true },
      },
      cargo = {
        features = "all",
      },
      procMacro = {
        enable = true,
      },
      inlayHints = {
        chainingHints = { enable = true },
        parameterHints = { enable = true },
        typeHints = { enable = true },
      },
    },
  },
}
