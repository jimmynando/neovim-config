return {
  "jimmynando/compass.nvim",

  -- Uses ~/repos/compass.nvim when it exists (see `dev` in init.lua),
  -- otherwise installs from GitHub.
  dev = true,

  -- Load on first use instead of at startup.
  cmd = "Compass",
  keys = {
    { "<leader>nn", "<cmd>Compass<cr>", desc = "Compass: navigation keyboard map" },
  },
}
