-- Custom keymaps (loaded on VeryLazy, overrides LazyVim defaults)
-- LazyVim defaults: ~/AppData/Local/nvim-data/lazy/LazyVim/lua/lazyvim/config/keymaps.lua
-- Check mappings: <leader>sk

local map = vim.keymap.set

-- move
map({ "n", "v" }, "gh", "^", { desc = "Move to Head" })
map({ "n", "v" }, "gl", "$", { desc = "Move to Tail" })

-- quit / exit
map({ "i", "v" }, "jk", "<ESC>")
map({ "t" }, "jk", "<C-\\><C-N>", { desc = "Exit Terminal Mode" })
map({ "t" }, "<ESC>", "<C-\\><C-N>", { desc = "Return to Terminal-Normal Mode" })

-- disable
map({ "n" }, "Q", "<Nop>")
map({ "n" }, "q", "<Nop>")

-- terminal
map({ "t" }, "<leader>td", "<C-\\><C-N><C-O>", { desc = "Close Terminal Buffer" })

-- file
map({ "n" }, "<leader>wq", "<cmd>wq<cr>", { desc = "Save and Quit" })
map({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><cmd>echo 'Changes Saved!'<cr><esc>", { desc = "Save File" })

-- windows
map("n", "<leader>wx", "<C-W>c", { desc = "Delete Window", remap = true })

-- buffers
map({ "n" }, "<leader>bf", "<cmd>FlyBuf<cr>", { desc = "FlyBuf Buffer List" })
map("n", "<C-x>", function()
  Snacks.bufdelete()
end, { desc = "Close Buffer" })
map("n", "<leader>bx", function()
  Snacks.bufdelete()
end, { desc = "Delete Buffer" })

-- swap: C-h/l for buffers (high freq), S-h/l for windows
map({ "n" }, "<C-h>", "<cmd>bprevious<cr>", { desc = "Prev Buffer" })
map({ "n" }, "<C-l>", "<cmd>bnext<cr>", { desc = "Next Buffer" })
map({ "n" }, "<S-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
map({ "n" }, "<S-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })
map({ "n" }, "<S-j>", "<C-w>j", { desc = "Go to Lower Window", remap = true })
map({ "n" }, "<S-k>", "<C-w>k", { desc = "Go to Upper Window", remap = true })

-- reload
map({ "n" }, "<leader>rr", function()
  vim.cmd.so("%")
  vim.notify("Reloaded!", vim.log.levels.INFO)
end, { desc = "Reload Current File" })
