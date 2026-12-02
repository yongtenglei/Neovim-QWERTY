-- Mini.map, open at startup like the old config. <leader>mm toggles it.
local mini_map = require("mini.map")
mini_map.setup()
vim.schedule(function()
  mini_map.open()
end)
