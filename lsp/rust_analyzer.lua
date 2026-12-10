return {
  filetypes = { "rust" },
  cmd = { "rust-analyzer" },
  -- rust-analyzer wants the workspace root, but every crate has a Cargo.toml,
  -- so `root_markers` would start one client per crate. Ask cargo instead;
  -- without cargo, fall back to the crate directory.
  root_dir = function(bufnr, on_dir)
    local file = vim.api.nvim_buf_get_name(bufnr)
    local crate = vim.fs.root(file, { "Cargo.toml" })
    if not crate then
      on_dir(vim.fs.root(file, { "rust-project.json", ".git" }))
      return
    end
    local cmd = { "cargo", "metadata", "--no-deps", "--format-version", "1", "--manifest-path", crate .. "/Cargo.toml" }
    local started = pcall(vim.system, cmd, { text = true }, function(out)
      local decoded, meta = pcall(vim.json.decode, out.stdout or "")
      on_dir((decoded and meta.workspace_root) or crate)
    end)
    if not started then
      on_dir(crate) -- No cargo: rust-analyzer cannot load a project anyway.
    end
  end,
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
