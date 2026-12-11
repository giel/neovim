local function recording()
  local register = vim.fn.reg_recording()
  return register ~= "" and "󰑋 " .. register or ""
end

local function list_indicator()
  return vim.wo.list and "󰈈" or "󰈉"
end

local function lsp_indicator()
  return #vim.lsp.get_clients({ bufnr = 0 }) > 0 and "" or ""
end

require("lualine").setup({
  options = {
    theme = "Tomorrow",
    component_separators = "",
    section_separators = "",
    globalstatus = true,
  },
  sections = {
    lualine_a = {
      { recording, color = { fg = "#ff9e64", gui = "bold" } },
      "mode",
      list_indicator,
    },
    lualine_b = { { "branch", icon = "" } },
    lualine_c = { { "filename", symbols = { modified = "*" } }, "diff" },
    lualine_x = { "filesize", "encoding", "fileformat", "filetype", lsp_indicator },
    lualine_y = { "selectioncount", "progress" },
    lualine_z = { "location" },
  },
  winbar = {
    lualine_a = { "diagnostics" },
    lualine_c = { { "filename", path = 3, symbols = { modified = "*" } }, "diff" },
  },
  inactive_winbar = {
    lualine_a = { "diagnostics" },
    lualine_c = { { "filename", symbols = { modified = "*" } } },
  },
  extensions = { "neo-tree" },
})
