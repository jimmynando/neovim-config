return {
  "jimmynando/dye.nvim",

  -- Uses ~/repos/dye.nvim when it exists (see `dev` in init.lua),
  -- otherwise installs from GitHub.
  dev = true,

  lazy = false,
  -- Load right after gruvbox (priority 1000) so gruvbox's setup() options
  -- are in place before Dye applies the saved theme.
  priority = 999,

  opts = {
    default = "gruvbox", -- used until a theme is picked with :Dye
    keymap = "<leader>dd",
  },
}
