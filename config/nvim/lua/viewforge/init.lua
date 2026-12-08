local M = {}

---Configure ViewForge's built-in behavior and optional plugin layer.
---The function is idempotent so health checks and offline tests can call it.
function M.setup()
  if vim.g.viewforge_initialized then
    return
  end
  vim.g.viewforge_initialized = true

  require("viewforge.options").setup()
  require("viewforge.keymaps").setup()
  require("viewforge.autocmds").setup()
  require("viewforge.commands").setup()
  require("viewforge.lazy").setup()
end

return M

