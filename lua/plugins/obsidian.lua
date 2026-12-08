return {
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  ---@module 'obsidian'
  ---@type obsidian.config
  lazy = true,
  ft = "markdown",
  opts = {
    legacy_commands = false,
    workspaces = {
      {
        name = "Obsidian Vault",
        path = "~/Documents/ObsidianVault/",
      },
    },
    picker = {
      name = "snacks.picker",
    },
  },
}
