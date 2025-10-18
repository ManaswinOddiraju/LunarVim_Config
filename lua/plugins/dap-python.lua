return {
  "mfussenegger/nvim-dap-python",
  dependencies = { "mfussenegger/nvim-dap" },
  ft = { "python" },
  config = function()
    local mason = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python"
    pcall(function() require("dap-python").setup("python") end)
  end,
}

