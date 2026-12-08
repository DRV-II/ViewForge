local project = require("viewforge.project")

---Wrap a Neo-tree filesystem mutation with the generic safe-mode boundary.
---@param command string
---@return function
local function safe_filesystem_command(command)
  return function(state)
    if project.safe_mode() then
      vim.notify(
        "Filesystem mutations are disabled by VIEWFORGE_SAFE_MODE.",
        vim.log.levels.WARN,
        { title = "ViewForge" }
      )
      return
    end
    -- Invoke the normal explorer action only after the generic safety check.
    require("neo-tree.sources.filesystem.commands")[command](state)
  end
end

return {
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {
      defaults = {
        layout_strategy = "horizontal",
        layout_config = { prompt_position = "top", preview_width = 0.55 },
        sorting_strategy = "ascending",
        border = true,
      },
      pickers = {
        find_files = { hidden = true },
      },
    },
    keys = {
      { "<C-p>", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Search project text" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Open buffers" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
      { "<leader>fc", "<cmd>Telescope commands<cr>", desc = "Commands" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help" },
      { "<leader>fd", "<cmd>Telescope diagnostics<cr>", desc = "Diagnostics" },
    },
  },
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    cmd = "Neotree",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      close_if_last_window = true,
      filesystem = {
        follow_current_file = { enabled = true },
        filtered_items = { hide_dotfiles = false, hide_gitignored = false },
        window = {
          mappings = {
            a = safe_filesystem_command("add"),
            d = safe_filesystem_command("delete"),
            r = safe_filesystem_command("rename"),
            c = safe_filesystem_command("copy_to_clipboard"),
            m = safe_filesystem_command("cut_to_clipboard"),
            p = safe_filesystem_command("paste_from_clipboard"),
          },
        },
      },
      window = { width = 34 },
    },
    keys = {
      { "<C-b>", "<cmd>Neotree toggle<cr>", desc = "Toggle explorer" },
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle explorer" },
      { "<leader>o", "<cmd>Neotree reveal<cr>", desc = "Reveal current file" },
    },
  },
}

