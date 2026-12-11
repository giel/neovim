local oil = require("oil")

oil.setup({
  default_file_explorer = false,
  keymaps = {
    ["<Esc>"] = { "actions.close", mode = "n" },
    ["<C-h>"] = false,
  },
  view_options = {
    show_hidden = true,
  },
})

vim.keymap.set("n", "<Space>-", function()
  oil.toggle_float()
end, { desc = "Oil: Open parent dir floating" })
vim.keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Oil: Open parent dir" })
