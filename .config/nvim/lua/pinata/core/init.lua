require("pinata.core.general")
require("pinata.core.keymap")
require("pinata.core.autocommand")

require("vim._core.ui2").enable({
  enable = true,
  msg = {
    targets = "cmd",
    dialog = {
      height = 0.5,
    },
    msg = {
      height = 0.5,
    },
    pager = {
      height = 0.999,
    },
  },
})


require("pinata.core.statusline")
