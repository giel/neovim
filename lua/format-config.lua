vim.api.nvim_create_autocmd("BufWritePre", {
  group = vim.api.nvim_create_augroup("FormatLuaOnSave", { clear = true }),
  pattern = "*.lua",
  callback = function(event)
    if vim.bo[event.buf].buftype ~= "" or not vim.bo[event.buf].modifiable then
      return
    end
    if vim.fn.executable("stylua") ~= 1 then
      vim.notify("StyLua is unavailable. Check :Mason.", vim.log.levels.WARN)
      return
    end

    local lines = vim.api.nvim_buf_get_lines(event.buf, 0, -1, false)
    local input = table.concat(lines, "\n") .. "\n"
    local result = vim
      .system({
        "stylua",
        "--stdin-filepath",
        event.file,
        "-",
      }, { stdin = input, text = true })
      :wait(3000)
    if result.code ~= 0 then
      vim.notify("StyLua failed: " .. vim.trim(result.stderr or ""), vim.log.levels.WARN)
      return
    end

    if result.stdout ~= input then
      local view = vim.fn.winsaveview()
      local formatted = vim.split(result.stdout:gsub("\n$", ""), "\n", { plain = true })
      vim.api.nvim_buf_set_lines(event.buf, 0, -1, false, formatted)
      vim.fn.winrestview(view)
    end
  end,
})
