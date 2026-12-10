# Neovim config rewrite — interaction contract

## Mission
Rewrite this config on the `vim-pack` branch so the user **absorbs** every part.
Learning comes before completeness.

- Old config: `main` branch (`git show main:<path>`); lazy.nvim, deleted here.
- Guide: <https://www.devas.life/effective-neovim-setup-for-agentic-coding-towards-2027/>
- Runtime: Neovim 0.13.0, built-in `vim.pack`, no lazy.nvim.
- Style: `.stylua.toml` (2 spaces); code comments in English, chat in Chinese.
- Augroup names carry no project prefix: `yank-highlight`, not `rey-yank-highlight`.

## Interaction contract
1. **One lesson per turn.** At most ~3 settings or one tiny module. Stop after
   it and wait for the user before the next lesson.
2. For each item explain:
   - what it does and its default;
   - every valid value when it is an enum (`:h '<option>'`);
   - a concrete example: the keys or command to run and the expected
     result (for display options, what changes on screen);
   - the tradeoff of the chosen value;
   - evidence: a `:h` tag, a guide section, or `main:<path>`;
   - how to verify it.
3. **Flag legacy choices.** If an old setting is outdated or not best for
   Neovim 0.13, say so, show the modern alternative, and let the user decide.
4. **No guessed claims.** If behavior is not in a primary source, verify it
   (local docs, plugin source, or web) before writing it.
5. After a step: `nvim --headless +qa`, `stylua --check`, the targeted check
   (`maparg`, `:lua print(vim.o.x)`, ...), then one focused commit. Never push.
6. **Show the change.** In the same reply, include the exact code added or
   changed (snippet or diff) plus a one-line summary, so the user does not need
   to open the files.
7. **Keep README.md in sync.** Every keymap addition, change, or removal must
   update the keymap table in `README.md` in the same commit. Write `README.md`
   in English.

## Evidence
- Local runtime docs: `/opt/homebrew/Cellar/neovim/0.13.0/share/nvim/runtime/doc/`
  (`pack.txt`, `map.txt`, `lua.txt`, `options.txt`, `lsp.txt`).
- Plugin docs/source: `~/.local/share/nvim/lazy/<plugin>/`.
- Previous config: `git show main:lua/rey/core/...` and `main:lua/rey/plugins/...`.
- Guide sections are cited as `guide §<n>`.

## Current layout
```text
init.lua                     bootstrap + load order
lua/rey/config/options.lua   plain options
lua/rey/config/keymaps.lua   plugin-free keymaps
```

Backlog, one lesson per commit:
1. `vim.hl.on_yank()` → `vim.hl.hl_op()` in `lua/rey/config/autocmds.lua`.
2. Drop `vim-visual-multi`, use |multicursor| (`Q`, `zq{motion}`, `vQ`, `q=`);
   `Q` is taken in `keymaps.lua`.
3. Drop `nvim-lspconfig`: add `root_markers` to `lsp/*.lua`.
4. Options: `'previewpopup'`, `'scrolloffpad'`, then `'autoread'`,
   `:packupdate`, `:detach!`.
Plugin-backed keymaps go in `lua/rey/plugins/keymaps.lua`, loaded last.
