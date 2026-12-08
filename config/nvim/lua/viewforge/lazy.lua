local M = {}
local lazy_commit = "85c7ff3711b730b4030d03144f6db6375044ae82"

---Bootstrap lazy.nvim unless the user explicitly requested offline startup.
---@return boolean
local function ensure_lazy()
  local path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
  if vim.uv.fs_stat(path) then
    vim.opt.rtp:prepend(path)
    return true
  end

  if vim.env.VIEWFORGE_OFFLINE == "1" then
    vim.notify("Offline mode: plugin bootstrap skipped.", vim.log.levels.WARN, { title = "ViewForge" })
    return false
  end

  local output = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    path,
  })
  if vim.v.shell_error ~= 0 then
    vim.notify("Unable to bootstrap lazy.nvim:\n" .. output, vim.log.levels.ERROR, { title = "ViewForge" })
    return false
  end

  output = vim.fn.system({ "git", "-C", path, "checkout", "--detach", lazy_commit })
  if vim.v.shell_error ~= 0 then
    vim.notify("Unable to pin lazy.nvim:\n" .. output, vim.log.levels.ERROR, { title = "ViewForge" })
    return false
  end

  vim.opt.rtp:prepend(path)
  return true
end

---Load the pinned plugin specification when the plugin manager is available.
function M.setup()
  if not ensure_lazy() then
    return
  end

  require("lazy").setup({
    spec = { { import = "viewforge.plugins" } },
    defaults = { lazy = true, version = false },
    install = { colorscheme = { "catppuccin", "habamax" } },
    checker = { enabled = false },
    change_detection = { notify = false },
    ui = { border = "rounded" },
  })
end

return M

