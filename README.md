# Neovim config

Minimal Neovim 0.13 config built on the built-in `vim.pack`. It grows one
module at a time.

## Layout

```text
init.lua
lua/rey/config/options.lua
lua/rey/config/keymaps.lua
lua/rey/config/autocmds.lua
lua/rey/terminal.lua
lua/rey/agent.lua
lua/rey/buffers.lua
lua/rey/project.lua
lua/rey/plugins/init.lua
lua/rey/plugins/ui.lua
lua/rey/plugins/dashboard.lua
lua/rey/plugins/symbol-usage.lua
lua/rey/plugins/mini-pairs.lua
lua/rey/plugins/mini-splitjoin.lua
lua/rey/plugins/mini-map.lua
lua/rey/plugins/indent.lua
lua/rey/plugins/guess-indent.lua
lua/rey/plugins/nvim-surround.lua
lua/rey/plugins/git.lua
lua/rey/plugins/harpoon.lua
lua/rey/plugins/flash.lua
lua/rey/plugins/treesitter.lua
lua/rey/plugins/markdown.lua
lua/rey/plugins/markview.lua
lua/rey/plugins/todo-comments.lua
lua/rey/plugins/aerial.lua
lua/rey/plugins/telescope.lua
lua/rey/plugins/blink.lua
lua/rey/plugins/lsp.lua
lua/rey/plugins/whichpy.lua
lua/rey/plugins/conform.lua
lua/rey/plugins/lint.lua
lua/rey/plugins/diagnostics.lua
lua/rey/plugins/yanky.lua
lua/rey/plugins/oil.lua
lua/rey/plugins/tree.lua
lua/rey/plugins/colors.lua
lua/rey/plugins/which-key.lua
lua/rey/plugins/tiny-cmdline.lua
lua/rey/plugins/im-select.lua
lua/rey/plugins/just-for-fun.lua
lua/rey/plugins/keymaps.lua
lsp/lua_ls.lua
lsp/gopls.lua
lsp/rust_analyzer.lua
lsp/basedpyright.lua
nvim-pack-lock.json
```

- `config/` is plugin-free: options, keymaps, autocmds.
- `plugins/init.lua` declares the `vim.pack` specs and loads group configs. Its
  `PackChanged` hook runs `make` after installing or updating
  `telescope-fzf-native.nvim`.
- `plugins/keymaps.lua` is loaded last, after every plugin config.
- `lsp/<name>.lua` is the whole server config: `cmd`, `filetypes`,
  `root_markers`, `settings`. `vim.lsp.enable()` loads it; no plugin needed.
- `nvim-pack-lock.json` pins plugin revisions and is tracked in git.
- `vim.pack` specs live in `plugins/init.lua`; update with
  `:lua vim.pack.update()`, review the lockfile diff, and commit it.

## Plugins

| Plugin | Purpose |
| --- | --- |
| tokyonight.nvim | Colorscheme (`tokyonight-night`) |
| alpha-nvim | Startup dashboard with recent files and project shortcuts |
| modes.nvim | Mode-colored cursorline, line numbers, and sign column |
| symbol-usage.nvim | LSP symbol usage counts above definitions |
| harpoon-lualine | Harpoon slot indicator in lualine |
| blink-emoji.nvim | Emoji completion source for blink.cmp |
| friendly-snippets | VS Code snippet collection loaded by blink's native source |
| mini.icons | Icon source; mocks `nvim-web-devicons` |
| mini.pairs | Auto-pairs in insert and command mode |
| mini.splitjoin | Toggle bracketed code between one line and one item per line |
| mini.map | Optional minimap |
| indent-blankline.nvim | Rainbow indent guides (`▎`) |
| guess-indent.nvim | Detect per-buffer tabs/spaces and indent width |
| nvim-surround | Add, delete, and change surrounding delimiters |
| lualine.nvim | Statusline (mode, branch, diff, filename, diagnostics, location) |
| bufferline.nvim | Buffer tabs with LSP diagnostics and pick mode |
| incline.nvim | Floating filename labels in each window |
| gitsigns.nvim | Git signs, inline blame, hunk actions |
| codediff.nvim | Side-by-side review workspace and Git history |
| gitlinker.nvim | Copy or open a stable URL for a line or range |
| nvim-highlight-colors | Paint hex, RGB, HSL, ANSI, and CSS variable colors |
| harpoon | Per-project file marks and a quick menu |
| flash.nvim | Search-label jumps and enhanced f/t motions |
| aerial.nvim | Symbol outline and Telescope symbol picker |
| nvim-treesitter | Parser installation plus Treesitter highlighting/indent (main branch) |
| nvim-treesitter-context | Sticky enclosing function/class headers above the window |
| rainbow-delimiters.nvim | Alternating colors for nested delimiters |
| nvim-ts-autotag | Close and rename paired HTML/JSX tags |
| vim-table-mode | Create and align Markdown/ReST tables while typing |
| tabular | Alignment backend used by vim-table-mode |
| vim-markdown | Markdown heading folds, TOC, and link navigation |
| markview.nvim | Inline Markdown/HTML/LaTeX preview |
| todo-comments.nvim | Highlight TODO/FIX/HACK/NOTE comments |
| mason.nvim | Installs LSP servers and tools |
| mason-tool-installer.nvim | Declarative list of Mason tools to install |
| whichpy.nvim | Select the Python interpreter for LSPs |
| blink.cmp | Completion, snippets, signature help, and Rust fuzzy matching |
| conform.nvim | Formatting on save and on demand |
| nvim-lint | Filetype-based linting after edits and writes |
| yanky.nvim | Persistent yank ring, SQLite storage |
| sqlite.lua | SQLite bindings for yanky |
| oil.nvim | File explorer as an editable directory buffer |
| nvim-tree.lua | Primary file tree explorer |
| which-key.nvim | Keymap discovery popup with labeled groups |
| tiny-cmdline.nvim | Floating ui2 command line, 20% from the top |
| im-select.nvim | Switch to ABC in Normal mode and restore the IME in Insert mode |
| duck.nvim | Hatch and cook a floating duck for fun |
| let-it-snow.nvim | Let snow fall in the current buffer |
| telescope.nvim | Fuzzy picker (depends on plenary.nvim) |
| plenary.nvim | Lua utility library used by Telescope and other plugins |
| gitignore.nvim | Generate `.gitignore` from templates |
| telescope-fzf-native.nvim | Native fzf sorter for Telescope; compiled by a `PackChanged` hook (`make`) |
| telescope-frecency.nvim | Frecency-ranked file picker; tracks master (v2 algorithm/DB) |

`nvim-treesitter` installs its parser list on first start. A `PackChanged` hook
runs `:TSUpdate` after the plugin itself is updated.

`nvim-treesitter-context` pins the enclosing function or class header above the
window when it scrolls out of view. `rainbow-delimiters.nvim` colors matching
delimiters by nesting depth; Lua also colors `function`/`if`/`for` blocks.

`mini.map` opens when the first normal file buffer is shown; the dashboard is
excluded. `<leader>mm` toggles it; because the prefix is still labeled Markdown
for `<leader>mp`, the minimap entry appears in that which-key group.

`guess-indent.nvim` overrides the global 2-space defaults per buffer from the
file's existing indentation. Tabs disable `expandtab`; spaces set `tabstop`,
`softtabstop`, and `shiftwidth` to the detected width. `.editorconfig` still
wins; `:GuessIndent` reruns detection manually.

`duck.nvim` and `let-it-snow.nvim` are opt-in fun: `<leader>dd` hatches a duck,
`<leader>dk` cooks it, and `<leader>sn` toggles snow in the current buffer.
Neither plugin affects normal editing.

`im-select.nvim` uses `macism` on macOS. It switches to
`com.apple.keylayout.ABC` on `InsertLeave` and restores the previous input
method on `InsertEnter`; no extra keymaps are needed.

`nvim-ts-autotag` closes and renames paired tags in HTML, JSX, TSX, XML, Vue,
Svelte, and similar filetypes when a Treesitter parser is available.

`vim-table-mode` creates and realigns tables while typing; `tabular` is its
alignment backend. The default `<leader>t` mappings are kept. Markdown and ReST
filetypes get their own corner characters automatically; no global table-mode
options are overridden.

`vim-markdown` adds heading folds, TOC commands, header navigation, and link
handling. Folding uses `foldmethod=expr`; `zM`/`zR` and the usual fold commands
work. Treesitter still provides the main highlighting; conceal remains off
because `conceallevel` stays at its default `0`.

`markview.nvim` renders Markdown, HTML, LaTeX, Typst, and YAML previews inline;
`<leader>mp` toggles the current buffer. It uses mini.icons and leaves `gx` to
vim-markdown. While previewing, Markview sets `conceallevel=3`; with heading
folds closed, the folded sections stay hidden until `zR`.

Harpoon keeps a small ordered file list per project. The four jumps use
`<C-h>`/`<C-j>`/`<C-k>`/`<C-l>`; add/menu use `<leader>H` so `<leader>h/j/k/l`
can navigate windows.

`flash.nvim` adds search labels: `ss` jumps to a typed pattern, `sS` jumps to
a Treesitter node. It also enhances `f`/`t`/`F`/`T` and `,`; `;` stays mapped
to command mode, so Flash skips it. `S` remains nvim-surround.

`Q` toggles a multicursor at the cursor. Neovim replays Normal commands,
mappings, and Insert-mode typing at every cursor; undo is atomic, so one `u`
reverts the whole session. `Q` no longer quits without saving (use `ZQ`), and
`<C-d>` is half-page scrolling again.

| Keys | Action |
| --- | --- |
| `Q` | Toggle a cursor here (`1Q` adds, `2Q` removes) |
| `zq{motion}` | Place cursors along a motion: `zq*` every match, `zqw` every word |
| `vQ` | Place a cursor on every line of the selection |
| `v zq{motion}` | Same, limited to the selection |
| `q=` | Toggle follow mode: motions replay per cursor |
| `]C` / `[C` | Jump to the next / previous cursor |
| `g CTRL-A` | Insert 1, 2, 3, … at each cursor |
| `<C-l>` / `gQ` | Clear cursors / restore the previous set |
| `<C-LeftMouse>` | Toggle a cursor at the click position |

`:g/pat/normal! nQ` places a cursor on every match and `:cdo normal! Q` on
every quickfix entry. Each cursor has its own registers; the yanks are joined
when the session ends. See `:h multicursor` for the limitations (same-line
cursors can drift, and `Q` is refused while a macro records).

Mason installs `lua_ls`, `gopls`, `rust_analyzer`, and `basedpyright`; they are
enabled with `vim.lsp.enable`.

`whichpy.nvim` selects a Python interpreter for basedpyright and remembers it
per directory. `<leader>fP` opens the Telescope picker; the uv locator is
enabled alongside workspace, pyenv, poetry, pdm, and conda. The selected
interpreter appears in the lualine `whichpy` component.

Inlay hints are enabled per buffer when an LSP client attaches. gopls,
basedpyright, and rust-analyzer request their own hint types in `lsp/*.lua`;
`<leader>uh` toggles the hints for the current buffer.

blink.cmp uses its native snippet preset and downloads the prebuilt Rust fuzzy
library from its release tag; if that fails it falls back to the Lua matcher.

Bufferline shows listed buffers; Incline adds a floating filename label in the
top-right of each window, but only when the layout has more than one window.

The alpha dashboard opens on startup. Its `r` button runs
`:Telescope oldfiles`; selecting a recent file also follows that file's
project cwd automatically. Other buttons cover a new file, file search, live
grep, settings, and quit.

`modes.nvim` auto-enables from its SourceHut repository and derives mode
colors from the `Diagnostic*` groups. `symbol-usage.nvim` adds LSP
reference/definition/implementation counts above symbols. The lualine `harpoon2` component shows marked Harpoon slots, and
blink.cmp includes an emoji source triggered by `:`. Friendly-snippets is
loaded by blink's native snippet source; LuaSnip is not required.

Conform formats supported filetypes on save; `vim.b.disable_autoformat = true`
or `vim.g.disable_autoformat = true` disables it. `<leader>df` disables it
globally, `<leader>ef` re-enables it, and `:FormatDisable!` disables it only
for the current buffer. Lint runs on buffer enter, after writes, and after
insert mode. Diagnostics are severity-sorted with rounded floats, inline
messages, and error-only underlines.

`nvim-highlight-colors` paints color literals with their actual color. It
handles hex, RGB, HSL, ANSI, and CSS variables; Tailwind is off. LSP document
colors are disabled so the same value is not painted twice.

`gitsigns` provides the sign column, inline blame, and hunk staging.
`codediff.nvim` opens a side-by-side review workspace for local changes;
`<leader>dv` opens it, `<leader>dh` shows the current file's history, and
`<leader>dH` shows repository history.

`gitlinker.nvim` copies a GitHub permalink for the current line or visual
selection with `<leader>gy`; `<leader>gY` opens the same URL in the browser.
The URL is pinned to a commit, so it remains valid as the branch moves.

`nvim-tree` is the primary explorer; `tt` toggles it. Its buffer-local
mappings cover `Enter/i`, `Tab`, `a/d/r`, `x/c/p`, `H/I`, `R`, `q`, and the
split keys. oil remains available at `<leader>-` for editable directory
buffers.

Entering a normal file buffer changes Neovim's cwd to the nearest project
root. It checks VCS markers first (`.git`, `.hg`, `.svn`), then common project
files (`pyproject.toml`, `package.json`, `Cargo.toml`, `go.mod`, `Makefile`,
`tsconfig.json`, and similar), then the attached LSP's root. Unnamed and
special buffers are ignored. Set `vim.g.auto_cwd = false` before startup to
start with it disabled, or press `<leader>pc` to toggle it at runtime.

Frecency uses the v2 database (`file_frecency_v2.bin`); the v1 file is kept
for rollback.

## Keymaps

Leader is `<Space>`.

The `<leader>y` mappings copy agent-ready context: `<leader>yf` and
`<leader>yp` copy a relative or absolute path with `#L<line>`; in Visual mode,
`<leader>yc` copies the selected lines as a Markdown code block with
`filename` and `line` attributes.

Neovim 0.12 `ui2` is enabled with `cmdheight=0`; tiny-cmdline renders `:`
commands as a centered floating window 20% from the top, aligned with blink's
completion menu.

Formatting is `<leader>cf` (Code → Format). `<leader>f` is a pure Find prefix
so which-key can label and expand it.

| Mode | Keys | Action |
| --- | --- | --- |
| n | `;` | Enter command mode |
| n | `<leader><CR>` | Clear search highlight |
| n | `<leader>yf` | Copy the relative path and line number |
| n | `<leader>yp` | Copy the absolute path and line number |
| x | `<leader>yc` | Copy the selection as a Markdown code block |
| n | `<leader>bd` | Delete the current buffer |
| n | `<leader>bD` | Delete hidden, unmodified buffers |
| n | `<leader>pc` | Toggle automatic project cwd |
| n | `<leader>w` | Write buffer |
| n | `<leader>q` | Quit window |
| n, t | `<C-t>` | Toggle floating terminal |
| n, t | `<C-\><C-\>` | Toggle the `:NE` side panel |
| n | `<leader>gg` | Toggle lazygit in a large floating terminal (95% of the screen) |
| n | `gb` | Pick a buffer from the bufferline |
| n | `]c` | Next git hunk (Vim's `]c` in diff mode) |
| n | `[c` | Previous git hunk (Vim's `[c` in diff mode) |
| n | `]t` | Next todo comment |
| n | `[t` | Previous todo comment |
| n | `<leader>gb` | Blame current line in a float |
| n | `<leader>gB` | Blame the buffer in a vertical split |
| n | `<leader>dv` | Open the CodeDiff review workspace |
| n | `<leader>dh` | Show the current file's history |
| n | `<leader>dH` | Show repository history |
| n, x | `<leader>gy` | Copy a Git permalink for the line or range |
| n, x | `<leader>gY` | Open the Git permalink in the browser |
| n | `<leader>gs` | Stage the buffer; unstage it when nothing is left |
| n | `<leader>gh` | Stage or unstage the hunk under the cursor |
| n | `<leader>gr` | Reset the hunk (discard its unstaged changes) |
| n | `<leader>v` | Toggle the aerial symbol outline |
| n | `<leader>fv` | Find symbols via aerial |
| n | `<leader>cf` | Format the buffer |
| v | `<leader>cf` | Format the selection |
| n | `<leader>uh` | Toggle LSP inlay hints |
| n | `<leader>Li` | LSP health report (`:checkhealth vim.lsp`) |
| n | `<leader>Ll` | Open the LSP log |
| n | `<leader>Lr` | Restart the LSP clients of the current buffer |
| n | `<leader>fh` | Find help tags |
| n | `<leader>fk` | Find keymaps |
| n | `<leader>ff` | Find files |
| n | `<leader>fP` | Select the Python interpreter |
| n | `<leader>fF` | Find files via frecency in the current workspace |
| n | `<leader>fs` | Select a Telescope picker |
| n | `<leader>fw` | Grep the word under the cursor |
| n | `<leader>fg` | Live grep |
| n | `<leader>fr` | Resume the last picker |
| n | `<leader>fd` | Diagnostics |
| n | `<leader>fo` | Recent files |
| n | `<leader>fb` | Buffers |
| n | `<leader>fy` | Open yank history |
| n | `<leader>ft` | Search project todos with Telescope |
| n | `<leader>-` | Open the parent directory in oil |
| n | `tt` | Toggle nvim-tree |
| n | `<leader>/` | Fuzzy search the current buffer |
| n | `<leader>f/` | Live grep open files |
| n | `<leader>fn` | Find Neovim config files |
| n | `B` | LSP hover documentation |
| n | `<leader>E` | Open diagnostic float |
| n | `<leader>rn` | Rename symbol (LSP) |
| n, x | `<leader>ca` | Code action (LSP) |
| n | `gd` | Go to definition |
| n | `gD` | Go to declaration |
| n | `gi` | Go to implementation |
| n | `gr` | References |
| n | `gt` | Go to type definition |
| n | `gO` | Document symbols via Telescope |
| n | `gW` | Workspace symbols via Telescope |

### Dashboard

The alpha dashboard is buffer-local; these keys work only on the startup screen.

| Mode | Keys | Action |
| --- | --- | --- |
| n | `e` | New file |
| n | `r` | Recently used files via Telescope |
| n | `f` | Find files |
| n | `t` | Find text |
| n | `s` | Open the Neovim config |
| n | `q` | Quit Neovim |

### Personal motions

| Mode | Keys | Action |
| --- | --- | --- |
| n | `H` | Start of line |
| n | `L` | End of line |
| n, v | `J` / `K` | Move 5 lines down / up |
| n | `=` / `-` | Next / previous search, centered |
| n | `ZR` | Restart Neovim and restore the session |

### Personal editing

| Mode | Keys | Action |
| --- | --- | --- |
| n | `<` / `>` | Indent / deindent the current line |
| v | `<` / `>` | Indent / deindent the selection, keep it selected |
| v | `<A-Down>` / `<A-Up>` | Move the selected lines down / up |
| n | `<leader>cc` / `<leader>cu` | Comment line / block |
| n | `<leader>cO` / `<leader>co` / `<leader>cA` | Comment above / below / end of line |
| n | `<leader>sc` | Toggle spell check |
| n | `<leader>rc` | Edit `init.lua` |
| n | `<leader>df` | Disable format on save |
| n | `<leader>ef` | Enable format on save |
| n | `<leader>ig` | Generate a `.gitignore` from templates |
| n | `<leader>mm` | Toggle the minimap |
| n | `<C-d>` | Select the word under the cursor / next occurrence |
| n | `<C-Down>` / `<C-Up>` | Add a cursor below / above |
| n | `n` / `N` | Next / previous match in a multi-cursor session |
| n | `q` / `Q` | Skip / remove the current cursor |
| n | `gS` | Toggle split/join for the bracketed code under the cursor |
| n | `<leader>mp` | Toggle Markdown preview |
| n | `<leader>dd` | Hatch a duck |
| n | `<leader>dk` | Cook the duck |
| n | `<leader>sn` | Toggle snow in the current buffer |
| t | `<Esc><Esc>` | Exit terminal mode |

### Windows and tabs

| Mode | Keys | Action |
| --- | --- | --- |
| n | `sk` / `sj` | Split above / below |
| n | `sh` / `sl` | Split left / right |
| n | `srh` / `srv` | Rotate the window layout |
| n | `<Up>` / `<Down>` | Increase / decrease window height |
| n | `<Left>` / `<Right>` | Increase / decrease window width |
| n | `ti` | New tab |
| n | `th` / `tl` | Previous / next tab (wraps around) |
| n | `tmh` / `tml` | Move tab left / right (stops at the ends) |
| n, x | `gt` / `gT` | Disabled with `<Nop>`; use `tl` / `th` |
| n | `bh` / `bl` | Previous / next buffer |
| n | `<leader>h` / `<leader>j` / `<leader>k` / `<leader>l` | Move focus left / down / up / right |

Window navigation is `<leader>h/j/k/l`. Harpoon's add/menu prefix is
`<leader>H`; its Ctrl jumps use `<C-h>`/`<C-j>`/`<C-k>`/`<C-l>`.

`gt` and `gT` are built-in tab motions, so they cannot be unmapped; they are
shadowed with `<Nop>` instead. In LSP buffers the buffer-local `gt` (type
definition) takes precedence and still works.

Trailing whitespace is removed on save except for `markdown`, `mail`,
`gitcommit`, `text`, `help`, and buffers without a filetype. Use
`:TrimWhitespace` to run it manually.

### Markdown tables

These are `vim-table-mode` defaults. Toggle and tableize mappings are global;
the rest are buffer-local while table mode is active.

| Mode | Keys | Action |
| --- | --- | --- |
| n | `<leader>tm` | Toggle table mode |
| n, x | `<leader>tt` | Turn the selection into a table |
| x | `<leader>T` | Tableize with a delimiter entered on the command line |
| n | `<leader>tr` | Realign the current table |
| n | `[|` / `]|` | Move to the previous / next cell in the row |
| n | `{|` / `}|` | Move to the cell above / below |
| n, x | `i|` / `a|` | Inner / around table cell text object |
| n | `<leader>tdd` | Delete the current row |
| n | `<leader>tdc` | Delete the current column |
| n | `<leader>tic` / `<leader>tiC` | Insert a column after / before the cursor |
| n | `<leader>tfa` / `<leader>tfe` | Add / evaluate a formula |
| n | `<leader>t?` | Echo the current cell |
| n | `<leader>ts` | Sort the table |

### Markdown navigation

These are `vim-markdown` defaults. `gx` and `ge` work in normal and visual
mode; the header motions also work in both modes.

| Mode | Keys | Action |
| --- | --- | --- |
| n, x | `gx` | Open the link under the cursor in the system handler |
| n, x | `ge` | Open the linked Markdown file for editing; falls back to `gf` |
| n, x | `]]` / `[[` | Next / previous header |
| n, x | `][` / `[]` | Next / previous sibling header |
| n, x | `]h` | Go to the current header |
| n, x | `]u` | Go to the parent header |

Useful commands:

| Command | Action |
| --- | --- |
| `:Toc` | Open a vertical TOC window |
| `:Toch` / `:Toct` | Open the TOC horizontally / in a new tab |
| `:InsertToc [level]` | Insert a TOC at the cursor |
| `:HeaderIncrease` / `:HeaderDecrease` | Shift heading levels |
| `:TableFormat` | Format the Markdown table under the cursor |

`ge` replaces Vim's backward end-of-word motion in Markdown buffers.
`vim_markdown_no_extensions_in_markdown = 1` lets wiki-style links resolve
without a `.md` extension.

### Harpoon

| Mode | Keys | Action |
| --- | --- | --- |
| n | `<leader>Ha` | Add the current file |
| n | `<leader>Hm` | Open the Harpoon menu |
| n | `<C-h>` | Select slot 1 |
| n | `<C-j>` | Select slot 2 |
| n | `<C-k>` | Select slot 3 |
| n | `<C-l>` | Select slot 4 |
| n | `<leader>H[` / `<leader>H]` | Previous / next marked file |
| n, x, o | `ss` | Flash jump to a typed pattern |
| n, x, o | `sS` | Flash jump to a Treesitter node |

### Incremental selection

| Mode | Keys | Action |
| --- | --- | --- |
| n, x | `<CR>` | Start/expand selection to the parent Treesitter node (LSP fallback) |
| n, x | `<BS>` | Shrink selection to the child Treesitter node (LSP fallback) |
| x | `<Tab>` | Expand selection to the enclosing locals.scm scope |

### Surround (plugin defaults)

| Mode | Keys | Action |
| --- | --- | --- |
| n | `ys{motion}{char}` | Surround a motion or text object |
| n | `ds{char}` | Delete the surrounding pair |
| n | `cs{target}{replacement}` | Change the surrounding pair |
| x | `S{char}` | Surround the visual selection |
| i | `<C-g>s{char}` | Surround at the cursor in insert mode |

### Completion (insert mode)

| Keys | Action |
| --- | --- |
| `<C-l>` | Show menu / show or hide documentation |
| `<C-e>` | Hide the menu |
| `<C-n>` / `<C-p>` | Next / previous item, then snippet / fallback |
| `<Up>` / `<Down>` | Previous / next item |
| `<Tab>` | Accept selected item, or select and accept the first |
| `<S-Tab>` | Previous item / previous snippet placeholder |
| `<C-k>` | Show or hide signature help |
| `<C-b>` / `<C-f>` | Scroll documentation up / down |

### Yank ring

| Mode | Keys | Action |
| --- | --- | --- |
| n, x | `p` | Put after the cursor from the yank ring |
| n, x | `P` | Put before the cursor from the yank ring |
| n, x | `gp` | Put after and leave the cursor after the text |
| n, x | `gP` | Put before and leave the cursor after the text |
| n | `<C-p>` | Replace the last put with the previous ring entry |
| n | `<C-n>` | Replace the last put with the next ring entry |

`p`/`P` now use yanky's ring instead of the default register. After a put, use
`<C-p>`/`<C-n>` to swap the inserted text for another history entry; editing or
moving cancels cycling.

Yanky follows `clipboard=unnamedplus` and may use `+` for put/cycle. If that
register is empty or lagging, the operation can fail with
`E353: Nothing in register +`; the buffer is unchanged. This is accepted.
Empty history entries are filtered and stale entries are removed to reduce it.

Inside Telescope, insert/normal mappings are `<C-j>`/`<C-k>` history,
`<C-n>`/`<C-p>` selection, `<Tab>` multi-select, `<C-q>` to quickfix, and `?`
for help.

Aerial uses Treesitter when the filetype has a parser. LSP clients provide
definitions, references, symbols, diagnostics, and rename for the configured
servers.

`;` shadows the built-in `;` (repeat the last `f`/`t` search); remove that
mapping if you rely on it.
