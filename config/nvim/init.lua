-- ViewForge entry point. The launcher isolates this configuration with
-- NVIM_APPNAME=viewforge so it cannot replace the user's normal editor setup.
if vim.fn.has("nvim-0.11") ~= 1 then
  vim.api.nvim_echo({ { "ViewForge requires Neovim 0.11 or newer.", "ErrorMsg" } }, true, {})
  return
end

require("viewforge").setup()

