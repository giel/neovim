require("neo-tree").setup({
  sort_case_insensitive = true,
  sources = { "filesystem", "buffers", "git_status" },
  filesystem = {
    follow_current_file = { enabled = true },
    hijack_netrw_behaviour = "open_default",
    window = {
      mappings = {
        ["."] = "toggle_hidden",
        ["ga"] = "git_add_file",
        ["gt"] = "git_toggle_file_stage",
      },
    },
    filtered_items = {
      visible = false,
      hide_dotfiles = true,
      hide_gitignored = false,
      hide_hidden = true,
      hide_by_name = { ".DS_Store", "thumbs.db" },
      always_show = {
        ".config",
        ".editorconfig",
        ".gitattributes",
        ".github",
        ".gitignore",
        ".obsidian",
        ".octopus",
        ".zshrc",
      },
      never_show = { ".DS_Store", "thumbs.db" },
    },
  },
  buffers = { follow_current_file = { enabled = true } },
  default_component_configs = {
    icon = {
      folder_empty = "",
      folder_empty_open = "",
    },
    git_status = {
      symbols = {
        added = "+",
        deleted = "−",
        modified = "~",
        renamed = "󰁕",
        untracked = "?",
        ignored = "○",
        unstaged = "󰄱",
        staged = "✓",
        conflict = "!",
      },
    },
  },
  source_selector = {
    sources = {
      { source = "filesystem", display_name = " 󰉓 Files " },
      { source = "git_status", display_name = " 󰊢 Git " },
      { source = "buffers", display_name = " Buffers " },
    },
  },
})

vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "NeoTree" })
