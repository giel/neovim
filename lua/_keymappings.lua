local map = vim.keymap.set

map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Instead of default ctrl-l that I already used in windows navigation:
-- undo multicursor selection
map("n", "<leader>q", function()
  local namespace = vim.api.nvim_create_namespace("nvim.multicursor")
  vim.api.nvim_buf_clear_namespace(0, namespace, 0, -1)
end, { desc = "Clear multicursors" })

-- Delete and paste without replacing the unnamed register.
map("n", "X", '"_x', { desc = "Delete char, no copy to register" })
map("s", "<leader>p", [["_d"+p]], { desc = "Replace selection from system clipboard" })
map("x", "<leader>p", '"_dP', { desc = "Paste without yanking" })
map({ "n", "v" }, "<leader>x", '"_d', { desc = "Delete without yanking" })

map("i", "<Up>", "<Nop>")
map("i", "<Down>", "<Nop>")

-- Window navigation and resizing.
map("n", "<C-Left>", "<C-w>h", { desc = "Goto window left" })
map("n", "<C-Right>", "<C-w>l", { desc = "Goto window right" })
map("n", "<C-Up>", "<C-w>k", { desc = "Goto window up" })
map("n", "<C-Down>", "<C-w>j", { desc = "Goto window down" })
map("n", "<C-S-Up>", "<cmd>resize +2<CR>")
map("n", "<C-S-Down>", "<cmd>resize -2<CR>")
map("n", "<C-S-Left>", "<cmd>vertical resize -2<CR>")
map("n", "<C-S-Right>", "<cmd>vertical resize +2<CR>")
map("n", "<C-h>", "<C-w>h", { desc = "Goto window left" })
map("n", "<C-l>", "<C-w>l", { desc = "Goto window right" })
map("n", "<C-k>", "<C-w>k", { desc = "Goto window up" })
map("n", "<C-j>", "<C-w>j", { desc = "Goto window down" })
map("n", "<F5>", "<cmd>split<CR>", { desc = "Split window horizontally" })
map("n", "<F6>", "<cmd>vsplit<CR>", { desc = "Split window vertically" })
map("n", "<F7>", "<cmd>wincmd K<CR>", { desc = "Move split to horizontal layout" })
map("n", "<F8>", "<cmd>wincmd H<CR>", { desc = "Move split to vertical layout" })

-- Move and indent lines.
map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Move down" })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Move up" })
map("i", "<A-j>", "<Esc><cmd>m .+1<CR>==gi", { desc = "Move down" })
map("i", "<A-k>", "<Esc><cmd>m .-2<CR>==gi", { desc = "Move up" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move down" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move up" })
map("v", "<", "<gv", { desc = "Move to left" })
map("v", ">", ">gv", { desc = "Move to right" })

map({ "i", "v", "n", "s" }, "<C-s>", "<cmd>w<CR><Esc>", { desc = "Save file" })
map({ "i", "v", "n", "s" }, "<D-s>", "<cmd>w<CR><Esc>", { desc = "Save file" })

map("n", "<leader>cS", "<cmd>w<CR><cmd>source %<CR>", { desc = "Save and source current buffer" })
map("n", "<leader>cs", "<cmd>w<CR><cmd>luafile %<CR>", { desc = "Save and run Lua buffer" })
map("n", "<leader>fn", "<cmd>enew<CR>", { desc = "New file" })
map("n", "<leader>lq", vim.diagnostic.setloclist, { desc = "Diagnostics location list" })
map("n", "<leader>v0", "<cmd>set relativenumber!<CR>", { desc = "Toggle relative line numbers" })
map("n", "<leader>v9", "<cmd>set number!<CR>", { desc = "Toggle line numbers" })
map("n", "<leader>vs", "<cmd>set spell!<CR>", { desc = "Toggle spell check" })
map("n", "<leader>vv", "<cmd>set list!<CR>", { desc = "Toggle invisible characters" })
map("n", "<leader>vw", "<cmd>set wrap!<CR>", { desc = "Toggle word wrap" })
