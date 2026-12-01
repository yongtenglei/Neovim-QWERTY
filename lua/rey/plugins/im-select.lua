-- Switch the macOS input method with the editor mode: ABC in Normal/Command
-- mode, the previous input method on InsertEnter. `macism` is the macOS CLI.
require("im_select").setup({
  default_im_select = "com.apple.keylayout.ABC",
  default_command = "macism",
})
