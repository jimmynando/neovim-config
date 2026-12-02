return {
  "ellisonleao/gruvbox.nvim",
  lazy = false,
  priority = 1000,

  config = function()
    vim.o.background = "dark"
    require("gruvbox").setup({
      contrast = "hard",
      italic = {
        strings = false,
        comments = false,
        emphasis = false,
      },
    })
    -- The colorscheme itself is applied by dye.nvim (see dye.lua).
  end,
}
