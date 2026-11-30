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
lua/rey/plugins/treesitter.lua
lua/rey/plugins/aerial.lua
lua/rey/plugins/telescope.lua
lua/rey/plugins/keymaps.lua
nvim-pack-lock.json
```

- `config/` is plugin-free: options, keymaps, autocmds.
- `plugins/init.lua` declares the `vim.pack` specs and loads group configs. Its
  `PackChanged` hook runs `make` after installing or updating
  `telescope-fzf-native.nvim`.
- `plugins/keymaps.lua` is loaded last, after every plugin config.
- `nvim-pack-lock.json` pins plugin revisions and is tracked in git.

## Plugins

| Plugin | Purpose |
| --- | --- |
| tokyonight.nvim | Colorscheme (`tokyonight-night`) |
| mini.icons | Icon source; mocks `nvim-web-devicons` |
| lualine.nvim | Statusline (mode, branch, diff, filename, diagnostics, location) |
| gitsigns.nvim | Git signs, inline blame, hunk actions |
| aerial.nvim | Symbol outline and Telescope symbol picker |
| nvim-treesitter | Parser installation plus Treesitter highlighting/indent (main branch) |
| telescope.nvim | Fuzzy picker (depends on plenary.nvim) |
| telescope-fzf-native.nvim | Native fzf sorter for Telescope; compiled by a `PackChanged` hook (`make`) |
| telescope-frecency.nvim | Frecency-ranked file picker; tracks master (v2 algorithm/DB) |

`nvim-treesitter` installs its parser list on first start. A `PackChanged` hook
runs `:TSUpdate` after the plugin itself is updated.

The first startup with frecency master migrates `file_frecency.bin` to
`file_frecency_v2.bin`; the v1 file is kept for rollback.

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
| n | `<leader>v` | Toggle the aerial symbol outline |
| n | `<leader>fv` | Find symbols via aerial |
| n | `<leader>fh` | Find help tags |
| n | `<leader>fk` | Find keymaps |
| n | `<leader>ff` | Find files |
| n | `<leader>fF` | Find files via frecency in the current workspace |
| n | `<leader>fs` | Select a Telescope picker |
| n | `<leader>fw` | Grep the word under the cursor |
| n | `<leader>fg` | Live grep |
| n | `<leader>fr` | Resume the last picker |
| n | `<leader>fd` | Diagnostics |
| n | `<leader>fo` | Recent files |
| n | `<leader>fb` | Buffers |
| n | `<leader>/` | Fuzzy search the current buffer |
| n | `<leader>f/` | Live grep open files |
| n | `<leader>fn` | Find Neovim config files |

Inside Telescope, the previous config's insert/normal mappings are preserved
(`<C-j>`/`<C-k>` history, `<C-n>`/`<C-p>` selection, `<Tab>` multi-select,
`<C-q>` to quickfix, `?` for help, and so on). `<leader>fy` (yank history)
will return with that extension.

Aerial uses Treesitter when the filetype has a parser, so it works for code
after the parsers finish installing. LSP arrives later in the rewrite.

`;` shadows the built-in `;` (repeat the last `f`/`t` search); remove that
mapping if you rely on it.
