vim.g.mapleader = " "
require("_settings")
require("_keymappings")

-- only to test colorscheme (but then also comment actual pack.add line to github)
-- vim.opt.runtimepath:prepend("/Users/giels/git/onedarker-giel.nvim")

-- must be registered before vim.pack.add to catch the first install
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(args)
    local name, kind = args.data.spec.name, args.data.kind
    if name == "markdown-preview.nvim" and (kind == "install" or kind == "update") then
      local result = vim.system({ "yarn", "install", "--frozen-lockfile" }, { cwd = args.data.path .. "/app" }):wait()
      if result.code ~= 0 then
        vim.notify("markdown-preview build failed:\n" .. result.stderr, vim.log.levels.ERROR)
      end
    end
  end,
})

vim.pack.add({
  -- onedarker-giel colorscheme
  "https://github.com/giel/onedarker-giel.nvim",
  -- Highlight color values in buffers.
  "https://github.com/catgoose/nvim-colorizer.lua",
  -- Show Git changes in the sign column.
  "https://github.com/lewis6991/gitsigns.nvim",
  -- Disable expensive features for large files, long lines, and macros.
  -- "https://github.com/LunarVim/bigfile.nvim",
  "https://github.com/pteroctopus/faster.nvim",
  -- optional for icon support
  "https://github.com/nvim-tree/nvim-web-devicons",
  -- cheatsheet for keys
  "https://github.com/folke/which-key.nvim",
  -- Status Line
  "https://github.com/nvim-lualine/lualine.nvim",
  -- fzf in lua (instead of telescope)
  "https://github.com/ibhagwan/fzf-lua",
  "https://github.com/DrKJeff16/project.nvim",
  "https://github.com/nvim-mini/mini.align",
  -- A vim-vinegar like file explorer that lets you edit your filesystem like a normal Neovim buffer.
  "https://github.com/stevearc/oil.nvim",
  -- Neo-tree dependencies and sidebar file explorer.
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/MunifTanjim/nui.nvim",
  { src = "https://github.com/nvim-neo-tree/neo-tree.nvim", version = "v3.x" },
  -- Live markdown preview in the browser.
  "https://github.com/iamcco/markdown-preview.nvim",
  -- Manage external editor tooling such as LSP servers, linters, and formatters.
  "https://github.com/mason-org/mason.nvim",
}, { confirm = false })

vim.cmd.colorscheme("onedarker-giel")
require("colorizer-config")
require("gitsigns-config")
-- require("bigfile").setup()
require("faster").setup()
require("nvim-web-devicons").setup()
require("which-key-config")
require("lualine-config")
require("fzf-config")
require("project-config")
require("align-config")
require("oil-config")
require("neo-tree-config")
require("markdown-preview-config")

-----------------------------------------------------------------------------------
-- LSP stuff START
-----------------------------------------------------------------------------------
-- mason for installing language servers
require("mason").setup({
  ui = {
    icons = {
      package_installed = "✓",
      package_pending = "➜",
      package_uninstalled = "-",
    },
  },
})

local mason_registry = require("mason-registry")
local mason_versions = {
  ["bash-language-server"] = "5.8.1",
  ["css-lsp"] = "4.10.0",
  gopls = "v0.24.0",
  ["html-lsp"] = "4.10.0",
  pyright = "1.1.414",
  stylua = "v2.6.0",
  ["terraform-ls"] = "v0.39.1",
  ["terragrunt-ls"] = "v0.0.6",
  ["typescript-language-server"] = "6.1.0",
}
local tools_to_install = {}
for name, version in pairs(mason_versions) do
  if not mason_registry.is_installed(name) or mason_registry.get_package(name):get_installed_version() ~= version then
    tools_to_install[#tools_to_install + 1] = name .. "@" .. version
  end
end
if #tools_to_install > 0 then
  vim.cmd.MasonInstall(tools_to_install)
end

require("lsp-config")
require("format-config")

vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    local message = #tools_to_install > 0 and "Mason loaded. Installing pinned tools."
      or "Mason loaded. Pinned tools are installed."
    vim.api.nvim_echo({ { message } }, true, {})
  end,
})
-----------------------------------------------------------------------------------
-- LSP stuff END
-----------------------------------------------------------------------------------
