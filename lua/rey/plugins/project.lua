-- Set the working directory to the detected project root. The old config
-- matched Go, Rust, and Node projects; git is still used as a fallback.
require("project").setup({
  patterns = { "go.mod", "go.work", "Cargo.toml", "package.json" },
})
