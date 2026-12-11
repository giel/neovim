-- Neovim now provides these global LSP mappings by default:
--
-- gra → code actions
-- gri → implementations
-- grn → rename
-- grr → references
-- grt → type definition
-- grx → run codelens
-- gO → document symbols
-- Ctrl-S in Insert mode → signature help

-- Go -------------------------------------------------------------------------
vim.lsp.config("gopls", {
  cmd = { "gopls" },
  filetypes = { "go", "gomod", "gowork" },
  root_markers = { "go.work", "go.mod", ".git" },
})

vim.lsp.enable("gopls")

-- Bash -----------------------------------------------------------------------
vim.lsp.config("bashls", {
  cmd = { "bash-language-server", "start" },
  filetypes = { "bash", "sh" },
  root_markers = { ".git" },
  settings = {
    bashIde = {
      globPattern = "*@(.sh|.inc|.bash|.command)",
    },
  },
})

vim.lsp.enable("bashls")

-- Terraform and Terragrunt ---------------------------------------------------
vim.lsp.config("terraformls", {
  cmd = { "terraform-ls", "serve" },
  filetypes = { "tf", "terraform", "terraform-vars" },
  root_markers = { { ".terraform", ".terraform.lock.hcl" }, ".git" },
})

vim.lsp.config("terragrunt_ls", {
  cmd = { "terragrunt-ls" },
  filetypes = { "hcl" },
  root_markers = { "terragrunt.hcl", ".git" },
})

vim.lsp.enable({ "terraformls", "terragrunt_ls" })

-- HTML, CSS, and TypeScript ---------------------------------------------------
vim.lsp.config("html", {
  cmd = { "vscode-html-language-server", "--stdio" },
  filetypes = { "html" },
  root_markers = { "package.json", ".git" },
  init_options = { provideFormatter = true },
})

vim.lsp.config("cssls", {
  cmd = { "vscode-css-language-server", "--stdio" },
  filetypes = { "css", "scss", "less" },
  root_markers = { "package.json", ".git" },
  init_options = { provideFormatter = true },
})

vim.lsp.config("ts_ls", {
  cmd = { "typescript-language-server", "--stdio" },
  filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
  root_markers = { { "tsconfig.json", "jsconfig.json", "package.json" }, ".git" },
})

vim.lsp.enable({ "html", "cssls", "ts_ls" })

-- Python ---------------------------------------------------------------------
vim.lsp.config("pyright", {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = {
    { "pyrightconfig.json", "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile" },
    ".git",
  },
})

vim.lsp.enable("pyright")
