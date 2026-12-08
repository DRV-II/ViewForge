local M = {}

---Create mappings that are useful even when ViewForge is started offline.
function M.setup()
  local map = vim.keymap.set

  map({ "n", "i", "v" }, "<C-s>", "<cmd>write<cr>", { desc = "Save file" })
  map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

  map("n", "<C-h>", "<C-w>h", { desc = "Focus left split" })
  map("n", "<C-j>", "<C-w>j", { desc = "Focus lower split" })
  map("n", "<C-k>", "<C-w>k", { desc = "Focus upper split" })
  map("n", "<C-l>", "<C-w>l", { desc = "Focus right split" })
  map("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Grow split vertically" })
  map("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Shrink split vertically" })
  map("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Shrink split horizontally" })
  map("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Grow split horizontally" })

  map("n", "<S-h>", "<cmd>bprevious<cr>", { desc = "Previous buffer" })
  map("n", "<S-l>", "<cmd>bnext<cr>", { desc = "Next buffer" })
  map("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Close buffer" })

  map("v", "J", ":move '>+1<cr>gv=gv", { desc = "Move selection down" })
  map("v", "K", ":move '<-2<cr>gv=gv", { desc = "Move selection up" })

  -- Leave terminal input mode without relying on terminal-specific Ctrl keys.
  map("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Leave terminal input mode" })
  map("t", "<C-h>", "<cmd>wincmd h<cr>", { desc = "Focus left split" })
  map("t", "<C-j>", "<cmd>wincmd j<cr>", { desc = "Focus lower split" })
  map("t", "<C-k>", "<cmd>wincmd k<cr>", { desc = "Focus upper split" })
  map("t", "<C-l>", "<cmd>wincmd l<cr>", { desc = "Focus right split" })
end

return M

