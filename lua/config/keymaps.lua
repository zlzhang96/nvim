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
map("n", "<leader>bx", function()
  Snacks.bufdelete()
end, { desc = "Delete Buffer" })
