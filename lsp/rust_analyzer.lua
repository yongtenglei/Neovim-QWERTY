return {
  filetypes = { "rust" },
  cmd = { "rust-analyzer" },
  -- shortcut: one client per crate; nvim-lspconfig ran `cargo metadata` to find
  -- the workspace root. Add that root_dir() if duplicate clients show up.
  root_markers = { "Cargo.toml", "rust-project.json", ".git" },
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
