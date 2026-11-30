-- Yank ring with persistent SQLite storage. The Telescope extension is
-- registered with the other Telescope extensions.
--
-- With clipboard=unnamedplus yanky uses the "+" register; when that register
-- is empty or lagging it can report E353. That is accepted: the operation is
-- skipped without changing the buffer.
require("yanky").setup({
  ring = {
    storage = "sqlite",
    -- Empty entries produce E353 when cycling reaches them.
    filter = function(entry)
      return entry.regcontents ~= nil and entry.regcontents ~= ""
    end,
  },
})

-- Clean empty rows left by older configurations (the old sqlite ring already
-- has several).
local history = require("yanky.history")
local entries = history.all()
for i = #entries, 1, -1 do
  local contents = entries[i].regcontents
  if contents == nil or contents == "" then
    history.delete(i)
  end
end
