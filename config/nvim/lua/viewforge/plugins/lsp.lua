return {
  {
    "hrsh7th/cmp-nvim-lsp",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { "hrsh7th/cmp-nvim-lsp" },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      vim.lsp.config("*", { capabilities = capabilities })

      vim.lsp.config("clangd", {
        cmd = { "clangd", "--background-index", "--clang-tidy", "--completion-style=detailed" },
        filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
        root_dir = function(bufnr, on_dir)
          -- Use the generic override, compilation metadata, or Git root in that order.
          local path = vim.api.nvim_buf_get_name(bufnr)
          on_dir(require("viewforge.project").root(path))
        end,
      })
      if vim.fn.executable("clangd") == 1 then
        vim.lsp.enable("clangd")
      end

      local group = vim.api.nvim_create_augroup("ViewForgeLsp", { clear = true })
      vim.api.nvim_create_autocmd("LspAttach", {
        group = group,
        desc = "Install language intelligence mappings for an attached buffer",
        callback = function(event)
          local map = function(keys, action, description, mode)
            vim.keymap.set(mode or "n", keys, action, { buffer = event.buf, desc = description })
          end

          map("gd", vim.lsp.buf.definition, "Go to definition")
          map("<F12>", vim.lsp.buf.definition, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gi", vim.lsp.buf.implementation, "Go to implementation")
          map("gr", vim.lsp.buf.references, "Find references")
          map("<S-F12>", vim.lsp.buf.references, "Find references")
          map("K", vim.lsp.buf.hover, "Hover documentation")
          map("<C-k>", vim.lsp.buf.signature_help, "Signature help", "i")
          map("<F2>", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action", { "n", "v" })
          map("<leader>cf", function()
            -- Formatting remains a deliberate user action because it changes source.
            vim.lsp.buf.format({ async = true })
          end, "Format buffer manually")
        end,
      })
    end,
  },
}

