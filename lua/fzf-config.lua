require("fzf-lua").setup({
  buffers = {
    -- Keep the current buffer selectable instead of using it as a header.
    fzf_opts = { ["--header-lines"] = "0" },
  },
  winopts = {
    fullscreen = false,
    height = 0.90,
    width = 0.80,
    row = 0.35,
    col = 0.50,
    preview = {
      wrap = false,
      hidden = false,
      vertical = "down:50%",
      horizontal = "right:60%",
      layout = "vertical",
      flip_columns = 100,
    },
  },
})

-- https://github.com/ibhagwan/fzf-lua#commands
local map = vim.keymap.set
map("n", "<leader>bg", "<cmd>FzfLua git_files<CR>", { desc = "Browse git files" })
map("n", "<leader>bh", "<cmd>FzfLua helptags<CR>", { desc = "Help tags" })
map("n", "<leader>bm", "<cmd>FzfLua manpages<CR>", { desc = "Man pages" })
map("n", "<leader>fb", "<cmd>FzfLua buffers<CR>", { desc = "Buffers" })
map("n", "<leader>ff", "<cmd>FzfLua files<CR>", { desc = "Find file" })
map("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>", { desc = "Live grep" })
map("n", "<leader>fW", "<cmd>FzfLua grep_cWORD<CR>", { desc = "Grep WORD under cursor" })
map("n", "<leader>fw", "<cmd>FzfLua grep_cword<CR>", { desc = "Grep word under cursor" })
map("n", "<leader>fr", "<cmd>FzfLua oldfiles<CR>", { desc = "Recent files" })
map("n", "<leader>fi", "<cmd>FzfLua builtin<CR>", { desc = "Find fzf builtins" })
map("n", "<leader>lw", "<cmd>FzfLua diagnostics_document<CR>", { desc = "Diagnostics" })
map("n", "<leader>ls", "<cmd>FzfLua lsp_document_symbols<CR>", { desc = "Document symbols" })
