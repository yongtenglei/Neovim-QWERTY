-- Yank ring with persistent SQLite storage. The Telescope extension is
-- registered with the other Telescope extensions.
--
-- clipboard=unnamedplus makes yanky use the "+" register for puts. That
-- register can be empty or lag behind the yank, which raises
-- E353: Nothing in register +. Keep native clipboard syncing, but make yanky
-- use the unnamed register for its put/cycle operations.
local yanky_utils = require("yanky.utils")
yanky_utils.get_default_register = function()
  return '"'
end

-- Visual mode reports v:register as "+" under unnamedplus. Map any clipboard
-- register back to the unnamed register for yanky's put/cycle paths.
local get_register = yanky_utils.get_register
yanky_utils.get_register = function(register)
  local resolved = get_register(register)
  return (resolved == "+" or resolved == "*") and '"' or resolved
end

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
