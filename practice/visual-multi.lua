-- Visual Multi practice range
--
-- Open:    nvim practice/visual-multi.lua
-- Reset:   :e!                                  discard current buffer edits
--          git restore practice/visual-multi.lua  discard saved edits
-- Format:  <leader>df                            disable format on save
--
-- Core keys:
--   <C-Down>/<C-Up>  add vertical cursors
--   <C-d>            select word under cursor / next occurrence
--   n/N              next/previous match
--   q/Q              skip/remove current cursor
--   c/d/y            change/delete/yank at every cursor
--   <Tab>            cursor mode <-> extend mode
--   <Esc>            exit
--
-- Exercise 1: vertical cursors
-- Select the four `local` lines and append ` -- checked` to each.
-- Try: gg, <C-Down> x3, A, type ` -- checked`, <Esc>.

local alpha = 1
local beta = 2
local gamma = 3
local delta = 4

-- Exercise 2: word occurrences
-- Rename every `old_name` to `new_name` using <C-d>, then c.
-- Try: put the cursor on old_name, <C-d> repeatedly, c, type new_name, <Esc>.

local old_name = "old"
local display = old_name
local copy = old_name
local fallback = old_name

-- Exercise 3: skip a match
-- Select every `skip_me`, skip the second one with q, then change the rest.
-- Try: <C-d> on skip_me, <C-d>, q, <C-d>, c, type kept, <Esc>.

local skip_me = 1
local keep_me = 2
local skip_me_again = 3
local skip_me_too = 4

-- Exercise 4: insert at every cursor
-- Add the prefix `local ` to all three values using <C-Down>, I.
-- Then press <Esc>.

first = "one"
second = "two"
third = "three"

-- Exercise 5: numeric increment
-- Select the three numbers with <C-Down>, then press <C-a>.
-- Expected: 10, 20, 30 become 11, 21, 31.

local count_a = 10
local count_b = 20
local count_c = 30

-- Exercise 6: operators and motions
-- Select three values with <C-Down>, then delete their words with dw.
-- Try: place cursors on one/two/three, dw, <Esc>.

local one = "one"
local two = "two"
local three = "three"

-- Exercise 7: extend mode
-- Start on the word `alpha` in the table, press <C-d> then <Tab>.
-- Extend the selections with `w` or `e`, then exit with <Esc>.

local values = { alpha, beta, gamma, delta }

-- Exercise 8: short recap
-- Use only these keys for a final pass:
--   <C-Down> x2, c, replace three lines, <Esc>
--   <C-d>, n, q, c, replace a repeated word, <Esc>

local replace_me = 1
local replace_me = 2
local replace_me = 3
