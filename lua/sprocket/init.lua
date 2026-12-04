local M = {}

M._initialized = false

function M.setup(opts)
  local config = require("sprocket.config")

  config.setup(opts)

  local active_clients = vim.lsp.get_clients({ name = "sprocket" })

  if #active_clients > 0 then
    require("sprocket.lsp").notify_config_changed()
    return
  end

  M._initialized = true

  require("sprocket.lsp").setup()
  require("sprocket.commands").setup()

  pcall(function()
    require("sprocket.language").setup()
  end)
end

function M.status()
  return require("sprocket.status").component()
end

function M.restart()
  require("sprocket.lsp").restart()
end

return M
