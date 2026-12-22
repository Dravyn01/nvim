vim.o.wrap = false

vim.o.background = 'dark'

vim.opt.nu = true
-- vim.opt.relativenumber = true
vim.opt.mouse = "a"
vim.opt.expandtab = true -- use space for tab
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.g.indent = 6

-- UI/Appearance
vim.opt.termguicolors = true
vim.opt.cmdheight = 1

vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8

-- SEARCH
vim.opt.incsearch = true
vim.opt.hlsearch = true

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.opt.undofile = true

vim.g.mapleader = " "

-- อนุญาตให้บัฟเฟอร์ซ่อนอยู่เมื่อเปลี่ยนไปบัฟเฟอร์อื่น
vim.opt.hidden = true
vim.opt.inccommand = "split"

vim.diagnostic.config({
  virtual_text = true,
  underline = true,
  signs = true,
  update_in_insert = false,
})
