local M = {}

---Install automatic behavior that never modifies project source.
function M.setup()
  local group = vim.api.nvim_create_augroup("ViewForge", { clear = true })

  vim.api.nvim_create_autocmd("TextYankPost", {
    group = group,
    desc = "Briefly highlight copied text",
    callback = function()
      vim.highlight.on_yank({ timeout = 150 })
    end,
  })

  vim.api.nvim_create_autocmd("BufReadPost", {
    group = group,
    desc = "Restore the last cursor position in ordinary files",
    callback = function(event)
      local mark = vim.api.nvim_buf_get_mark(event.buf, '"')
      local line_count = vim.api.nvim_buf_line_count(event.buf)
      if mark[1] > 0 and mark[1] <= line_count then
        pcall(vim.api.nvim_win_set_cursor, 0, mark)
      end
    end,
  })
end

return M

