return {
  "saghen/blink.cmp",
  opts = function(_, opts)
    opts.keymap.preset = "super-tab"
    opts.keymap["<Tab>"] = require("blink.cmp.keymap.presets").get("super-tab")["<Tab>"]
  end,
}
