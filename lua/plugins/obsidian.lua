return {
  "obsidian-nvim/obsidian.nvim",
  version = "*",
  ft = "markdown",

  opts = {
    -- Use the new ":Obsidian <command>" form only (hides a deprecation warning)
    legacy_commands = false,

    workspaces = {
      -- The work vault, mounted from the server (e.g. with sshfs)
      { name = "work", path = "~/vault" },
    },

    -- nanquim already renders Markdown; obsidian.nvim's UI would draw on top of it
    ui = { enable = false },

    -- Don't add or rewrite the YAML block at the top of notes on save;
    -- the vault is shared with people using Obsidian on the server
    frontmatter = { enabled = false },
  },
}
