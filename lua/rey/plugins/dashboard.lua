-- Startup dashboard. `r` opens the recent-files picker; selecting a file
-- triggers the project-cwd autocmd and starts in that project's root.
local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

dashboard.section.header.val = {
  [[ ...............',,........,;;'............... ]],
  [[ ...............,,','......,'','.............. ]],
  [[ ...............,'..','....,,.',.............. ]],
  [[ ...............,'...',;,..',..,,............. ]],
  [[ ...............,'.....',,.',...,'............ ]],
  [[ ...............,'.......,,,'...,,............ ]],
  [[ ...............,'.......':;....,,............ ]],
  [[ ...............,,........;;....,,............ ]],
  [[ ................,'.............,;............ ]],
  [[ .................,,'............',,.......... ]],
  [[ ..................,'..............,,......... ]],
  [[ ................','................,'........ ]],
  [[ ..............',,'.................,,........ ]],
  [[ ...........'','....................,,........ ]],
  [[ .........','.......................';........ ]],
  [[ ........,,'........................,,........ ]],
  [[ .......,'........................,,'......... ]],
  [[ ......,,........................';'.......... ]],
  [[ ......,'.........................,;'......... ]],
  [[ ......,'..........................','........ ]],
  [[ ......,'...........................','....... ]],
  [[ ......,'............................',....... ]],
  [[ ......',.............................,'...... ]],
  [[ .......,'............................',...... ]],
  [[ .......',............................',...... ]],
  [[ ........',...........................,,...... ]],
  [[ .........,,..........................,'...... ]],
  [[ ..........,,........................,'....... ]],
  [[ ..........,;...........'',;'......',,........ ]],
  [[ ..........;,...',,'.',,,',;,.'.'',,.......... ]],
  [[ ..........',''''',,'''....''','''............ ]],
  [[ ............................................. ]],
}

dashboard.section.buttons.val = {
  dashboard.button("e", "  New file", ":ene <BAR> startinsert<CR>"),
  dashboard.button("r", "  Recently used files", ":Telescope oldfiles<CR>"),
  dashboard.button("f", "  Find file", ":Telescope find_files<CR>"),
  dashboard.button("t", "  Find text", ":Telescope live_grep<CR>"),
  dashboard.button("s", "  Settings", ":e $HOME/.config/nvim/init.lua | :cd %:p:h | split . | wincmd k | pwd<CR>"),
  dashboard.button("q", "  Quit NVIM", ":qa<CR>"),
}

local fortune = ""
if vim.fn.executable("fortune") == 1 then
  fortune = vim.fn.system("fortune -s") or ""
end
dashboard.section.footer.val = fortune
dashboard.section.header.opts.hl = "Title"
dashboard.section.buttons.opts.hl = "Debug"
dashboard.section.footer.opts.hl = "Conceal"
dashboard.config.opts.noautocmd = true

alpha.setup(dashboard.config)

-- Alpha renders its own screen; hide the gutter and restore it when a real
-- file replaces the dashboard.
local saved_window = {
  number = vim.wo.number,
  relativenumber = vim.wo.relativenumber,
  statuscolumn = vim.wo.statuscolumn,
  signcolumn = vim.wo.signcolumn,
  cursorline = vim.wo.cursorline,
  foldcolumn = vim.wo.foldcolumn,
}

local function clean_alpha_window()
  if vim.bo.filetype ~= "alpha" then
    return
  end
  vim.wo.number = false
  vim.wo.relativenumber = false
  vim.wo.statuscolumn = ""
  vim.wo.signcolumn = "no"
  vim.wo.cursorline = false
  vim.wo.foldcolumn = "0"
end

local function restore_window()
  if not saved_window then
    return
  end
  local values = saved_window
  saved_window = nil
  vim.schedule(function()
    vim.wo.number = values.number
    vim.wo.relativenumber = values.relativenumber
    vim.wo.statuscolumn = values.statuscolumn
    vim.wo.signcolumn = values.signcolumn
    vim.wo.cursorline = values.cursorline
    vim.wo.foldcolumn = values.foldcolumn
  end)
end

local alpha_group = vim.api.nvim_create_augroup("alpha-window", { clear = true })
vim.api.nvim_create_autocmd("User", {
  pattern = "AlphaReady",
  group = alpha_group,
  callback = clean_alpha_window,
})
vim.api.nvim_create_autocmd("FileType", {
  pattern = "alpha",
  group = alpha_group,
  callback = clean_alpha_window,
})
vim.api.nvim_create_autocmd("FileType", {
  group = alpha_group,
  callback = function()
    if vim.bo.filetype ~= "alpha" then
      restore_window()
    end
  end,
})
vim.api.nvim_create_autocmd("BufWinLeave", {
  group = alpha_group,
  callback = function()
    if vim.bo.filetype == "alpha" then
      restore_window()
    end
  end,
})
