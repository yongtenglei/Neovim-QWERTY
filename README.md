# Neovim config

Minimal Neovim 0.12 config built on the built-in `vim.pack`. It is rewritten
from the previous lazy.nvim setup and grows one lesson at a time.

## Layout

```text
init.lua
lua/rey/config/options.lua
lua/rey/config/keymaps.lua
lua/rey/config/autocmds.lua
lua/rey/terminal.lua
lua/rey/plugins/init.lua
lua/rey/plugins/ui.lua
lua/rey/plugins/git.lua
lua/rey/plugins/keymaps.lua
nvim-pack-lock.json
```

- `config/` is plugin-free: options, keymaps, autocmds.
- `plugins/init.lua` declares the `vim.pack` specs and loads group configs.
- `plugins/keymaps.lua` is loaded last, after every plugin config.
- `nvim-pack-lock.json` pins plugin revisions and is tracked in git.

## Plugins

| Plugin | Purpose |
| --- | --- |
| tokyonight.nvim | Colorscheme (`tokyonight-night`) |
| mini.icons | Icon source; mocks `nvim-web-devicons` |
| lualine.nvim | Statusline (mode, branch, diff, filename, diagnostics, location) |
| gitsigns.nvim | Git signs, inline blame, hunk actions |

## Keymaps

Leader is `<Space>`.

| Mode | Keys | Action |
| --- | --- | --- |
| n | `;` | Enter command mode |
| n | `<leader><CR>` | Clear search highlight |
| n | `<leader>w` | Write buffer |
| n | `<leader>q` | Quit window |
| n, t | `<C-t>` | Toggle floating terminal |
| n | `<leader>gg` | Toggle lazygit in a large floating terminal (95% of the screen) |
| n | `]c` | Next git hunk (Vim's `]c` in diff mode) |
| n | `[c` | Previous git hunk (Vim's `[c` in diff mode) |
| n | `<leader>gb` | Blame current line in a float |
| n | `<leader>gB` | Blame the buffer in a vertical split |
| n | `<leader>gs` | Stage the buffer; unstage it when nothing is left |
| n | `<leader>gh` | Stage or unstage the hunk under the cursor |
| n | `<leader>gr` | Reset the hunk (discard its unstaged changes) |

`;` shadows the built-in `;` (repeat the last `f`/`t` search); remove that
mapping if you rely on it.
