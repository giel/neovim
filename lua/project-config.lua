require("project").setup({
  fzf_lua = { enabled = true },
  lsp = { enabled = false },
  patterns = { ".git", "Makefile", "package.json" },
})

vim.keymap.set("n", "<leader>fp", "<cmd>Project fzf-lua<CR>", { desc = "Recent Projects" })
