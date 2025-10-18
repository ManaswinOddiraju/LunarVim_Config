return {
  "nvim-treesitter/nvim-treesitter",
  opts = function(_, opts)
    opts = opts or {}
    opts.ensure_installed = vim.list_extend(opts.ensure_installed or {}, {
      "bash", "json", "lua", "python", "latex", "yaml",
    })
    opts.highlight = opts.highlight or {}
    opts.highlight.enable = true
    opts.highlight.disable = { "latex" } -- let VimTeX handle LaTeX
    return opts
  end,
}

