return {
  "EdenEast/nightfox.nvim",
  lazy = false,
  priority = 1000,
  opts = {
    options = {
      styles = {
        comments = "NONE",
        functions = "italic",
      },
    },
  },
  config = function(_, opts)
    require("nightfox").setup(opts)
    vim.cmd.colorscheme(vim.g.__astro_theme or "carbonfox")
  end,
}

