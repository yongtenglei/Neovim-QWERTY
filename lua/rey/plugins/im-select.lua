-- Switch the macOS input method with the editor mode: ABC in Normal/Command
-- mode, the previous input method on InsertEnter. `macism` is the macOS CLI.
require("im_select").setup({
  default_im_select = "com.apple.keylayout.ABC",
  default_command = "macism",
  -- Switch synchronously: the async child can race the next mode change.
  async_switch_im = false,
})

-- Without an initial saved state, the first InsertEnter can switch a Chinese
-- Normal-mode session to ABC. Record the input method that was active when
-- Neovim started so the first insert restores it.
if vim.fn.executable("macism") == 1 then
  local current = vim.fn.system({ "macism" }):gsub("%s+$", "")
  if vim.v.shell_error == 0 and current ~= "" then
    vim.g.im_select_saved_state = current
  end
end
