local align = require("mini.align")
align.setup()

-- Default keybindings:
-- ga  align
-- gA  Align with preview

-- Allow <leader>t to show and select predefined separators
require("which-key").add({
  { "<leader>t", group = "tabularize", mode = "x" },
})

local function align_selected_lines(separator)
  local anchor = vim.fn.line("v")
  local cursor = vim.fn.line(".")
  local first = math.min(anchor, cursor) - 1
  local last = math.max(anchor, cursor)
  local lines = vim.api.nvim_buf_get_lines(0, first, last, false)
  local aligned = align.align_strings(lines, {
    split_pattern = vim.pesc(separator),
    merge_delimiter = " ",
  }, {
    pre_justify = { align.gen_step.trim("both", "keep") },
  })

  vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })
  vim.api.nvim_buf_set_lines(0, first, last, false, aligned)
end

-- predefined separators
local separators = {
  [","] = ",",
  [":"] = ":",
  ["="] = "=",
  ["\\"] = "|",
  ["|"] = "|",
  d = "--",
}

for key, separator in pairs(separators) do
  vim.keymap.set("x", "<leader>t" .. key, function()
    align_selected_lines(separator)
  end, { desc = "Align on " .. separator })
end

-- Testing area:
--
-- afafa,hahaha,aa
-- gd, gggg, gg
-- adad, gat, ii
--
--
-- afafa  | jajaj | kkk |
-- h      | jaj   | KKK |
-- hahaha | j     |     |
