return {
  n = {
    ["<leader>fe"] = { "<cmd>Neotree focus filesystem<cr>", desc = "File explorer" },
    ["<leader>fb"] = { "<cmd>Neotree focus buffers<cr>", desc = "Buffer explorer" },
    ["<leader>fg"] = { "<cmd>Neotree focus git_status<cr>", desc = "Git explorer" },
    -- Toggle horizontal terminal (Alt+1)
    ["<A-1>"] = { "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Toggle horizontal terminal" },

    -- Toggle vertical terminal (Alt+2)
    ["<A-2>"] = { "<cmd>ToggleTerm direction=vertical<cr>", desc = "Toggle vertical terminal" },

    -- Toggle floating terminal (Alt+3)
    ["<A-3>"] = { "<cmd>ToggleTerm direction=float<cr>", desc = "Toggle floating terminal" },
  },
  t = {
    -- Same toggles inside terminal mode
    ["<A-1>"] = { "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Toggle horizontal terminal" },
    ["<A-2>"] = { "<cmd>ToggleTerm direction=vertical<cr>",   desc = "Toggle vertical terminal" },
    ["<A-3>"] = { "<cmd>ToggleTerm direction=float<cr>",      desc = "Toggle floating terminal" },
  },
}

