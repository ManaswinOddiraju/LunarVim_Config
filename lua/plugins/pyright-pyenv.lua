return {
  {
    "AstroNvim/astrolsp",
    opts = {
      servers = {
        pyright = {
          on_new_config = function(new_config, root_dir)
            local sep = package.config:sub(1,1)
            local home = vim.loop.os_homedir()
            local pyenv_root = os.getenv("PYENV_ROOT") or (home .. sep .. ".pyenv")
            local versions_dir = pyenv_root .. sep .. "versions"
            -- find nearest .python-version
            local dot = vim.fs.find(".python-version", { upward = true, path = root_dir })[1]
            local ver = nil
            if dot then
              local lines = vim.fn.readfile(dot)
              ver = (lines and lines[1]) or nil
            end

            -- choose interpreter (priority: activated VIRTUAL_ENV > pyenv from .python-version > fallback)
            local py = nil
            local venv = os.getenv("VIRTUAL_ENV")
            if venv and #venv > 0 and vim.fn.executable(venv .. sep .. "bin" .. sep .. "python") == 1 then
              py = venv .. sep .. "bin" .. sep .. "python"
            elseif ver then
              local candidate = versions_dir .. sep .. ver .. sep .. "bin" .. sep .. "python"
              if vim.fn.executable(candidate) == 1 then
                py = candidate
              end
            end
            py = py or (vim.fn.exepath("python") ~= "" and vim.fn.exepath("python")) or "python"

            new_config.settings = new_config.settings or {}
            new_config.settings.python = new_config.settings.python or {}
            new_config.settings.python.pythonPath = py

            -- helpful for import resolution when using pyenv virtualenv names
            if ver then
              new_config.settings.python.venvPath = versions_dir
              new_config.settings.python.venv = ver
            end
          end,
        },
      },
    },
  },
}

