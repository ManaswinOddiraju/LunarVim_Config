return {
  {
    "AstroNvim/astrolsp",
    ---@type AstroLspOpts
    opts = {
      servers = {
        pyright = {
          settings = {
            python = {
              pythonPath = vim.fn.exepath("python"), -- use the python Neovim sees
            },
          },
        },
        texlab = {},
        marksman = {},
      },
    },
  },
}

