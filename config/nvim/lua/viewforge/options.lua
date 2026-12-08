local M = {}

---Apply conservative editor defaults without triggering project actions.
function M.setup()
  vim.g.mapleader = " "
  vim.g.maplocalleader = " "

  local opt = vim.opt
  opt.number = true
  opt.relativenumber = true
  opt.cursorline = true
  opt.signcolumn = "yes"
  opt.termguicolors = true
  opt.mouse = "a"
  opt.showmode = false
  opt.completeopt = { "menu", "menuone", "noselect" }
  opt.splitbelow = true
  opt.splitright = true
  opt.scrolloff = 5
  opt.sidescrolloff = 5
  opt.ignorecase = true
  opt.smartcase = true
  opt.incsearch = true
  opt.hlsearch = true
  opt.wrap = false
  opt.linebreak = true
  opt.breakindent = true
  opt.list = true
  opt.listchars = { tab = "» ", trail = "·", extends = "›", precedes = "‹", nbsp = "␣" }
  opt.updatetime = 250
  opt.timeoutlen = 400
  opt.confirm = true
  opt.autoread = true
  opt.hidden = true

  -- Preserve the indentation behavior from the original classic Vim setup.
  opt.expandtab = true
  opt.shiftwidth = 4
  opt.softtabstop = 0
  opt.tabstop = 8
  opt.smarttab = true

  opt.undofile = true
  opt.swapfile = true
  opt.backup = false
  opt.writebackup = true
end

return M

