-- Start with the smallest useful set: buffer UI.
-- More options are added only when there is a concrete reason.

local opt = vim.opt

-- Absolute number on the cursor line, relative numbers on the other lines.
opt.number = true
opt.relativenumber = true

-- Always reserve the sign column, so text does not shift when signs appear.
opt.signcolumn = "yes"

-- Unified gutter: signs on the left, then a right-aligned line number.
-- Wrapped screen lines stay blank so numbers are not repeated. CursorLineNr
-- is used for the current line so modes.nvim can recolor the number too.
opt.statuscolumn = "%s%=%#CursorLineNr#%{v:relnum==0?v:lnum:''}%#LineNr#%{v:relnum>0&&v:virtnum==0?v:relnum:''} "

-- Highlight the cursor line. Window-local; redraw is slightly slower.
opt.cursorline = true

-- Cursor shapes and blink timing from the old config. modes.nvim also
-- appends its Cursor highlight group for per-mode colors.
opt.guicursor = {
  "n-v-c:block-Cursor/lCursor-blinkwait1000-blinkon1000-blinkoff1000",
  "i-ci:ver1-Cursor/lCursor-blinkwait1000-blinkon1000-blinkoff1000",
  "r:hor50-Cursor/lCursor-blinkwait100-blinkon100-blinkoff100",
}

-- Use the system clipboard for the unnamed register.
-- Requires a working provider (:checkhealth clipboard).
opt.clipboard = "unnamedplus"

-- Mouse in all modes (old choice; the guide prefers keyboard-only).
opt.mouse = "a"

-- Hide the -- INSERT --/-- VISUAL -- message; a statusline will show mode.
opt.showmode = false

-- 24-bit color. Neovim auto-detects truecolor, but setting it explicitly keeps
-- the intent visible.
opt.termguicolors = true

-- Default border for every floating window.
opt.winborder = "rounded"

-- Let the terminal window/tab title show the current file.
opt.title = true

-- Limit the completion popup to 10 rows (0 = use available screen space).
opt.pumheight = 10

-- Slight pseudo-transparency for the popup menu. Range 0-100; 0-30 is the
-- useful range, and it works best with 'termguicolors'.
opt.pumblend = 10

-- Briefly jump to the matching bracket when one is inserted.
-- The duration is controlled by 'matchtime'.
opt.showmatch = true

-- Matching bracket stays visible for 2 tenths of a second (0.2s).
-- Note: tenths, not milliseconds.
opt.matchtime = 2

-- Show invisible whitespace. listchars keys: eol, tab, space, multispace,
-- lead, leadmultispace, leadtab, trail, extends, precedes, conceal, nbsp.
opt.list = true
opt.listchars = { tab = "▸ ", trail = "▫", nbsp = "␣" }

-- Indent wrapped lines to match the line's own indentation.
-- Only visible while 'wrap' is on.
opt.breakindent = true

-- Wrap long lines. Neovim defaults to on, which matches the old config.
-- The guide turns this off for code review; switch to false for that style.
opt.wrap = true

-- Wrap at word boundaries instead of in the middle of a word.
-- Only has an effect while 'wrap' is on.
opt.linebreak = true

-- Indentation: 2 spaces, matching .stylua.toml (indent_width = 2).
-- The old config used 4; the guide uses 2.
opt.expandtab = true
opt.tabstop = 2
opt.shiftwidth = 2

-- Soft tab stops: <Tab> moves to the next 2-column stop, <BS> reverses it.
-- 0 disables this; a negative value reuses 'shiftwidth'.
opt.softtabstop = 2

-- Copy the previous line's indentation when opening a new line.
-- Neovim's default is already on; kept explicit for clarity.
opt.autoindent = true

-- C-like smart indentation after "{" and before "}".
-- cindent is intentionally not set: it would override smartindent, and a
-- Treesitter indentexpr will override both later.
opt.smartindent = true

-- Persistent undo. Stored under "state" instead of "cache": cache directories
-- may be purged, which would silently drop undo history.
opt.undofile = true
local undodir = vim.fn.stdpath("state") .. "/undo"
vim.fn.mkdir(undodir, "p")
opt.undodir = undodir

-- No swap files (kept from the old config). Recovery is impossible, and big
-- files stay fully in memory.
opt.swapfile = false

-- Keep the write-failure safety net. The guide disables this, but the docs
-- warn that a failed write followed by exit loses both the original file and
-- the new contents.
opt.writebackup = true

-- Temporary backups live under state, never next to the edited file.
-- "//" encodes the full path in the backup name, so names stay unique.
local backupdir = vim.fn.stdpath("state") .. "/backup//"
vim.fn.mkdir(backupdir, "p")
opt.backupdir = backupdir

-- Preview :substitute effects while typing.
-- Example: type `:%s/foo/bar/g` and watch the matches change before <CR>;
-- <Esc> cancels and restores. "nosplit" previews in the buffer; "split" also
-- shows off-screen results in a preview window.
opt.inccommand = "split"

-- Ask before discarding unsaved changes; "!" still forces the command.
opt.confirm = true

-- Write changed buffers before commands that would otherwise fail
-- (:edit, :quit, window close). Implies 'autowrite'.
opt.autowriteall = true

-- Case-insensitive search unless the pattern contains an uppercase letter.
opt.ignorecase = true
opt.smartcase = true

-- Treat "-" as part of a word, so kebab-case names move as one word.
opt.iskeyword:append("-")

-- Let :find / gf search subdirectories ("**" recursive search).
opt.path:append("**")

-- First <Tab>: longest common prefix and menu; later <Tab>s cycle matches.
opt.wildmode = "longest:full,full"

-- Ignore build artifacts in file-name completion and glob().
-- Patterns use autocmd wildcard syntax; :set+= is preferred for additions.
opt.wildignore = {
  "*/node_modules/*",
  "*.o",
  "*.obj",
  "*.pyc",
  "*.class",
  "*.jar",
}

-- New splits open to the right / below.
opt.splitright = true
opt.splitbelow = true

-- Keep context above and below the cursor. 99 is kept from the old config
-- (the guide uses 10).
opt.scrolloff = 99

-- Timing in milliseconds.
-- updatetime: CursorHold delay (swap files are off).
opt.updatetime = 250
-- timeoutlen: wait for a mapped sequence; ttimeoutlen: wait for key codes.
opt.timeoutlen = 300
opt.ttimeoutlen = 0

-- Neovim 0.12 ui2: floating messages and command line. cmdheight=0 lets
-- tiny-cmdline own the command line instead of reserving a bottom row.
opt.cmdheight = 0
require("vim._core.ui2").enable({})
