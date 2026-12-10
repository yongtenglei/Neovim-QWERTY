return {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  -- Nearest marker wins; a nested list means "any of these" (:h lsp-root_markers).
  root_markers = {
    { ".emmyrc.json", ".luarc.json", ".luarc.jsonc" },
    { ".luacheckrc", ".stylua.toml", "stylua.toml", "selene.toml", "selene.yml" },
    ".git",
  },
  settings = {
    Lua = {
      diagnostics = {
        globals = { "vim" },
      },
    },
  },
}
