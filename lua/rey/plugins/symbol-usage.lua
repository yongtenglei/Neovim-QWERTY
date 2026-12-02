-- Show LSP reference/definition/implementation counts above symbols.
local function hl(name)
  return vim.api.nvim_get_hl(0, { name = name })
end

vim.api.nvim_set_hl(0, "SymbolUsageRounding", { fg = hl("CursorLine").bg, italic = true })
vim.api.nvim_set_hl(0, "SymbolUsageContent", { bg = hl("CursorLine").bg, fg = hl("Comment").fg, italic = true })
vim.api.nvim_set_hl(0, "SymbolUsageRef", { fg = hl("Function").fg, bg = hl("CursorLine").bg, italic = true })
vim.api.nvim_set_hl(0, "SymbolUsageDef", { fg = hl("Type").fg, bg = hl("CursorLine").bg, italic = true })
vim.api.nvim_set_hl(0, "SymbolUsageImpl", { fg = hl("@keyword").fg, bg = hl("CursorLine").bg, italic = true })

local function text_format(symbol)
  local fragments = {}
  local stacked = symbol.stacked_count > 0 and (" | +%s"):format(symbol.stacked_count) or ""

  if symbol.references then
    local usage = symbol.references <= 1 and "usage" or "usages"
    local num = symbol.references == 0 and "no" or symbol.references
    fragments[#fragments + 1] = ("%s %s"):format(num, usage)
  end
  if symbol.definition then
    fragments[#fragments + 1] = symbol.definition .. " defs"
  end
  if symbol.implementation then
    fragments[#fragments + 1] = symbol.implementation .. " impls"
  end

  return table.concat(fragments, ", ") .. stacked
end

require("symbol-usage").setup({ text_format = text_format })
