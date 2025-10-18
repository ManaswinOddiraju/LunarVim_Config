return {
  "lervag/vimtex",
  ft = { "tex", "plaintex", "latex" },
  init = function()
    vim.cmd("filetype plugin on")
    vim.g.vimtex_compiler_latexmk = {
      executable = "latexmk",
      continuous = 1,
      options = {
        "-xelatex",
        "-file-line-error",
        "-synctex=1",
        "-interaction=nonstopmode",
      },
    }
    vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_view_general_options = '-x "zathura --synctex-forward=%n:0:%b"'
    vim.g.vimtex_complete_enabled = 1
  end,
}

