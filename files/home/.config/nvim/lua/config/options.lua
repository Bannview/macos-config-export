vim.g.mapleader = " "
vim.g.maplocalleader = " "

if not string.find(vim.env.PATH or "", "/opt/homebrew/bin", 1, true) then
  vim.env.PATH = "/opt/homebrew/bin:" .. (vim.env.PATH or "")
end

vim.opt.guicursor = ""
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = true

local undo_dir = vim.fs.joinpath(vim.fn.stdpath("state"), "undo")
vim.opt.undodir = undo_dir

vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 200
vim.opt.timeoutlen = 300
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.clipboard = "unnamedplus"
vim.opt.isfname:append("@-@")

vim.fn.mkdir(undo_dir, "p")
