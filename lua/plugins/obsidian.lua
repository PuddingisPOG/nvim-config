return {
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  ---@module 'obsidian'
  ---@type obsidian.config
  lazy = false,
  opts = function()
    return {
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
      templates = {
        folder = "~/Documents/ObsidianVault/templates/",
        date_format = "%Y-%m-%d-%a",
        time_format = "%H:%M",
      },
      checkbox = {
        enabled = true,
        create_new = true,
        order = { " ", "~", "!", ">", "x" },
      },
      note_id_func = require("obsidian.builtin").title_id,
    }
  end,
}
