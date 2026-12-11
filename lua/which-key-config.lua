local which_key = require("which-key")

which_key.setup({
  preset = "helix",
  win = {
    no_overlap = true,
    border = "single",
    padding = { 0, 0 },
    title = true,
    title_pos = "left",
    zindex = 1000,
  },
  layout = {
    width = { min = 20 },
    spacing = 3,
  },
  keys = {
    scroll_down = "<c-d>",
    scroll_up = "<c-u>",
  },
  icons = {
    separator = "",
    group = "+",
  },
  plugins = {
    presets = {
      operators = true,
      motions = true,
      text_objects = true,
      windows = false,
      nav = true,
      z = true,
      g = true,
    },
  },
})

which_key.add({
  { "<leader>b", group = "browse fzf" },
  { "<leader>c", group = "code related" },
  { "<leader>f", group = "file search/find" },
  { "<leader>l", group = "LSP" },
  { "<leader>t", group = "tabs/buffers actions" },
  { "<leader>v", group = "Text/view options" },
})
