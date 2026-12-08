local M = {}

---Register user-facing commands that explain state without mutating it.
function M.setup()
  vim.api.nvim_create_user_command("ViewForgeContext", function()
    local path = vim.api.nvim_buf_get_name(0)
    vim.notify(require("viewforge.project").describe(path), vim.log.levels.INFO, { title = "ViewForge" })
  end, { desc = "Describe project context for the current file" })
end

return M

