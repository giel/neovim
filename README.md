# nvim

My Neovim config lives in `~/.config/nvim` and uses Neovim's built-in `vim.pack` plugin manager.
It is a new start trying to be as minimal as possible.

## External dependencies

Install these tools separately and make sure Neovim can find them on
your `PATH`:

- **Neovim >= 0.12** and **Git** for the configuration and the native
  `vim.pack` plugin manager.
- **`fzf`** for the pickers, **`rg`** (ripgrep) for live grep, and
  optionally **`fd`** for file discovery.
- **Node.js and npm** for Mason's Bash, HTML, CSS, TypeScript, and Python
  language servers. 
- **Yarn** to build `markdown-preview.nvim`.
- **Go** is needed to install `gopls`.
- **`curl` or `wget`**, plus **`tar`**, **`gzip`**, and **`unzip`**,
  for Mason to download and unpack tools.
- A **Nerd Font** selected in your terminal if you want file and
  statusline icons to render correctly.

Mason installs the language server binaries. Run `:checkhealth mason`
and `:checkhealth fzf-lua` to check their external tools.

### Optional external dependency Node.js host

Neovim's `neovim` npm package is a separate host for Node.js remote
plugins. Mason's Node.js-based language servers use Node.js directly.
On this machine, Yarn Classic manages the host. To update that copy
to version 5.5.0, run this in the shell:

```sh
yarn global add neovim@5.5.0
```

Restart Neovim and run `:checkhealth vim.provider` to confirm which
host and version it found.

### Optional external dependency Python provider

Neovim uses `pynvim` for Python remote plugins. Pyright is a separate
language server managed by Mason.

On this machine, Homebrew manages `uv`, and `uv` manages `pynvim`.
Install the provider in the shell with:

```sh
uv tool install pynvim
```

If a Homebrew Python upgrade leaves the launcher pointing to a missing
interpreter, rebuild the tool environment:

```sh
uv tool install --reinstall --python /opt/homebrew/bin/python3 pynvim
```

Restart Neovim and run `:checkhealth vim.provider` to verify the provider.

## Updating packages

Start Neovim with `nvim`.

To update just the colorscheme after pushing your changes to GitHub, run:

```vim
:lua vim.pack.update({ "onedarker-giel.nvim" })
```

To update all packages, run:

```vim
:lua vim.pack.update()
```

Review the changes in the confirmation buffer. Run `:write` to apply them,
then restart Neovim to load the updated packages.

## LSPs

LSPs are installed using Mason, but the standard LSP client and configuration for Neovim is used.

### Adding a language server

1. Open `:Mason` to find the server's package name. Add that name to the
   `mason_versions` table in [`init.lua`](init.lua) with the version you
   want to pin. On startup, Mason installs that version if the package is
   missing or a different version is installed. To install a specific
   version manually, use `:MasonInstall <package-name>@<version>`.
2. In [`lua/lsp-config.lua`](lua/lsp-config.lua), register the server with
   `vim.lsp.config()` and enable it with `vim.lsp.enable()`. Use the server's
   executable and launch arguments for `cmd`, Neovim's filetype names for
   `filetypes`, and project files or directories for `root_markers`.

For example, the Mason package `terraform-ls` is registered under the
Neovim config name `terraformls`:

```lua
vim.lsp.config("terraformls", {
  cmd = { "terraform-ls", "serve" },
  filetypes = { "tf", "terraform", "terraform-vars" },
  root_markers = { { ".terraform", ".terraform.lock.hcl" }, ".git" },
})

vim.lsp.enable("terraformls")
```

Restart `nvim`, let Mason finish installing the server, and reopen a
matching file. Run `:set filetype?` to check the filetype and
`:checkhealth vim.lsp` to confirm that the server attached.

### Updating language servers

1. Run `:MasonUpdate` to refresh Mason's package registry.
2. Find the desired version in `:Mason` and update its pin in
   `mason_versions` in [`init.lua`](init.lua). Keep the `v` prefix if
   the version includes it.
3. Restart Neovim and wait for Mason to install the pinned version.
   The `u` and `U` shortcuts in Mason can update tools directly, but the
   startup check restores the configured versions of pinned servers.

## Formatting Lua

Lua files are formatted on save with the Mason-managed StyLua binary.
The formatter uses two spaces for indentation. Update its pin in
`mason_versions` the same way you would update a language server.
