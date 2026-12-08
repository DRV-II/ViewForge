local M = {}

---Provide :checkhealth viewforge diagnostics without changing the host.
function M.check()
  vim.health.start("ViewForge")

  if vim.fn.has("nvim-0.11") == 1 then
    vim.health.ok("Neovim 0.11 or newer is available")
  else
    vim.health.error("Neovim 0.11 or newer is required")
  end

  for _, tool in ipairs({ "git", "rg", "clangd" }) do
    if vim.fn.executable(tool) == 1 then
      vim.health.ok(tool .. " is available at " .. vim.fn.exepath(tool))
    else
      vim.health.warn(tool .. " is unavailable")
    end
  end

  local path = vim.api.nvim_buf_get_name(0)
  local project = require("viewforge.project")
  local git_root = project.git_root(path)
  vim.health.info("Project root: " .. project.root(path))
  vim.health.info("Filesystem safe mode: " .. (project.safe_mode() and "enabled" or "disabled"))
  if git_root then
    vim.health.info("Git root: " .. git_root)
  else
    vim.health.info("Current buffer is not in a valid Git worktree")
  end
end

return M
