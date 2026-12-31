vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function(args)
    vim.keymap.set("n", "<leader>vm", "<cmd>MarkdownPreviewToggle<CR>", {
      buffer = args.buf,
      desc = "Toggle markdown preview",
    })
  end,
})
