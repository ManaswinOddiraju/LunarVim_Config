return {
  {
    "AstroNvim/astrocore",
    opts = {
      features = {
        format_on_save = {
          enabled = true,
          timeout_ms = 10000,
        },
      },
    },
  },
  {
    "stevearc/conform.nvim",
    opts = {
    format_on_save = function(bufnr)
      -- Skip for very large files if you want:
      -- local max = 200 * 1024; if vim.fn.getfsize(vim.api.nvim_buf_get_name(bufnr)) > max then return end
      return { timeout_ms = 2000, lsp_fallback = true }
    end,
      formatters_by_ft = {
        python = { "black" },
        -- tex = { "latexindent" }, -- uncomment if you want TeX formatting
      },
      formatters = {
        black = { prepend_args = { "--line-length", "88" } },
      },
    },
  },
}

