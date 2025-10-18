return {
  "AstroNvim/astrocore",
  opts = function(_, opts)
    opts = opts or {}
    clipboard="unnamedplus"
    opts.mappings = opts.mappings or {}
    local maps = opts.mappings
    maps.n = maps.n or {}
    maps.t = maps.t or {}

    -- LaTeX keymaps
    maps.n["<leader>x"]  = { desc = "+LaTeX" }
    maps.n["<leader>xc"] = { "<cmd>VimtexCompile<cr>", desc = "Compile" }
    maps.n["<leader>xx"] = { "<cmd>VimtexView<cr>",    desc = "Compile and View" }
    -- Markdown Preview

    -- Format buffer
    maps.n["<leader>lf"] = {
      function()
        require("conform").format({ timeout_ms = 10000, lsp_fallback = true })
      end,
      desc = "Format buffer",
    }
    -- maps.n["<leader>fe"] = { "<cmd>Neotree focus filesystem<cr>", desc = "File explorer" }
    -- maps.n["<leader>fb"] = { "<cmd>Neotree focus buffers<cr>", desc = "Buffer explorer" }
    -- maps.n["<leader>fg"] = { "<cmd>Neotree focus git_status<cr>", desc = "Git explorer" }
    -- Toggle horizontal terminal (Alt+1)
    maps.n["<leader>1"] = { "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Toggle horizontal terminal" }
    -- Toggle vertical terminal (Alt+2)
    maps.n["<leader>2"] = { "<cmd>ToggleTerm direction=vertical<cr>", desc = "Toggle vertical terminal" }
    -- Toggle floating terminal (Alt+3)
    maps.n["<leader>3"] = { "<cmd>ToggleTerm direction=float<cr>", desc = "Toggle floating terminal" }
    -- Same toggles inside terminal mode
    maps.t["<leader>1"] = { "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Toggle horizontal terminal" }
    maps.t["<leader>2"] = { "<cmd>ToggleTerm direction=vertical<cr>",   desc = "Toggle vertical terminal" }
    maps.t["<leader>3"] = { "<cmd>ToggleTerm direction=float<cr>",      desc = "Toggle floating terminal" }
        -- helper to jump to Nth window
    local function focus_win(n)
      local wins = vim.api.nvim_tabpage_list_wins(0)
      if wins[n] then
        vim.api.nvim_set_current_win(wins[n])
      end
    end

    -- Ctrl-1 .. Ctrl-9 to jump to split N
    for i = 1, 9 do
      maps.n["<C-" .. i .. ">"] = {
        function() focus_win(i) end,
        desc = "Focus window " .. i,
      }
    end

    return opts
  end,
}

