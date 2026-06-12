-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- keep cursor centered
vim.opt.scrolloff = 999

-- show invisible characters
vim.opt.list = true
-- vim.opt.listchars = "tab:»»,space:·,trail:·,lead: ,eol:↲,extends:→,precedes:←,nbsp:+"
vim.opt.listchars = "tab:▸ ,trail:·,leadmultispace: ,extends:→,precedes:←"

vim.opt.showbreak = "↪"

-- soft wrap long lines
vim.opt.wrap = true

-- always show tabline
vim.opt.showtabline = 2

-- no swapfile
-- vim.opt.swapfile = false
