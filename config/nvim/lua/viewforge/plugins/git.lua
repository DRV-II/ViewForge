return {
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      current_line_blame = false,
      signcolumn = true,
      on_attach = function(bufnr)
        local path = vim.api.nvim_buf_get_name(bufnr)
        if not require("viewforge.project").git_root(path) then
          return false
        end

        local gitsigns = require("gitsigns")
        local map = function(keys, action, description)
          vim.keymap.set("n", keys, action, { buffer = bufnr, desc = description })
        end

        -- Git actions are exposed only after the buffer passed root validation.
        map("]c", function()
          if vim.wo.diff then
            vim.cmd.normal({ "]c", bang = true })
          else
            gitsigns.nav_hunk("next")
          end
        end, "Next Git hunk")
        map("[c", function()
          if vim.wo.diff then
            vim.cmd.normal({ "[c", bang = true })
          else
            gitsigns.nav_hunk("prev")
          end
        end, "Previous Git hunk")
        map("<leader>gp", gitsigns.preview_hunk, "Preview Git hunk")
        map("<leader>gb", gitsigns.toggle_current_line_blame, "Toggle Git line blame")
      end,
    },
  },
}
