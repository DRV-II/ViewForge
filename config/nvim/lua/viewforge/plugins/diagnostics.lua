return {
  {
    "folke/trouble.nvim",
    cmd = "Trouble",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = { focus = true },
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Problems panel" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<cr>", desc = "Quickfix panel" },
    },
    init = function()
      vim.diagnostic.config({
        severity_sort = true,
        underline = true,
        signs = true,
        update_in_insert = false,
        virtual_text = { spacing = 3, source = "if_many" },
        float = { border = "rounded", source = true },
      })

      vim.keymap.set("n", "]d", function()
        vim.diagnostic.jump({ count = 1, float = true })
      end, { desc = "Next diagnostic" })
      vim.keymap.set("n", "[d", function()
        vim.diagnostic.jump({ count = -1, float = true })
      end, { desc = "Previous diagnostic" })
      vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Diagnostic detail" })
    end,
  },
}

