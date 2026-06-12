-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- recommend to check (telescope)keymaps

local mode_n = { "n" } -- Normal mode
local mode_v = { "v" }
local mode_i = { "i" }
local mode_t = { "t" } -- Terminal mode
local mode_nv = { "n", "v" }
local mode_iv = { "i", "v" }
local opt_n = { noremap = true }
local opt_ns = { noremap = true, silent = true }
local opt_nb = { noremap = true, buffer = true }
local opt_nbs = { noremap = true, buffer = true, silent = true }
local opt_nse = { noremap = true, silent = true, expr = true }

local mappings = {
  -- Basic

  -- { from = "jh", to = "<ESC>", mode = mode_iv, opt = opt_ns },
  { from = "jk", to = "<ESC>", mode = mode_iv, opt = opt_ns },
  -- 2. Terminal 模式下也可以用 jk 退出到 Terminal-Normal 模式（比 C-\ C-N 爽太多）
  { from = "jk", to = "<C-\\><C-N>", mode = mode_t, opt = opt_ns, desc = "Exit Terminal Mode" },

  { from = "<C-c>", to = "<ESC>", mode = mode_i, opt = opt_ns },
  -- { from = "W", to = "<CMD>w<CR> <CMD>echo 'Changes Saved!'<CR>", mode = mode_n, opt = opt_n },
  { from = "Q", to = "<CMD>q<CR>", mode = mode_n, opt = opt_ns },
  { from = "<leader>wq", to = "<CMD>wq<CR>", mode = mode_n, opt = opt_ns, desc = "Save and Quit" },
  { from = "<leader><CR>", to = "<CMD>noh<CR>", mode = mode_n, opt = opt_ns, desc = "Clear hlsearch" },
  { from = "<ESC>", to = "<CMD>noh<CR>", mode = mode_n, opt = opt_ns },
  { from = "q", to = "", mode = mode_n, opt = opt_ns },
  -- { from = "dam", to = "<CMD>delmarks!<CR>", mode = mode_n, opt = opt_ns, desc = "Delete All Marks" },

  -- Move
  -- { from = "j", to = "v:count == 0 ? 'gj' : 'j'", mode = mode_nv, opt = opt_nse },
  -- { from = "<Down>", to = "v:count == 0 ? 'gj' : 'j'", mode = mode_nv, opt = opt_nse },
  -- { from = "k", to = "v:count == 0 ? 'gk' : 'k'", mode = mode_nv, opt = opt_nse },
  -- { from = "<Up>", to = "v:count == 0 ? 'gk' : 'k'", mode = mode_nv, opt = opt_nse },
  -- { from = "J", to = "G", mode = mode_nv, opt = opt_ns },
  -- { from = "H", to = "^", mode = mode_nv, opt = opt_ns },
  -- { from = "L", to = "$", mode = mode_nv, opt = opt_ns },
  { from = "gh", to = "^", mode = mode_nv, opt = opt_ns },
  { from = "gl", to = "$", mode = mode_nv, opt = opt_ns },
  -- Move Lines
  { from = "<A-j>", to = "<CMD>m .+1<CR>==", mode = mode_n, opt = opt_ns, desc = "Move Down" },
  { from = "<A-k>", to = "<CMD>m .-2<CR>==", mode = mode_n, opt = opt_ns, desc = "Move Up" },
  { from = "<A-j>", to = ":m '>+1<CR>gv=gv", mode = mode_v, opt = opt_ns, desc = "Move Down " },
  { from = "<A-k>", to = ":m '<-2<CR>gv=gv", mode = mode_v, opt = opt_ns, desc = "Move Up " },

  -- Windows
  { from = "sv", to = "<CMD>vsp<CR>", mode = mode_n, opt = opt_ns },
  { from = "sh", to = "<CMD>sp<CR>", mode = mode_n, opt = opt_ns },
  { from = "sx", to = "<C-w>c", mode = mode_n, opt = opt_ns },
  { from = "so", to = "<C-w>o", mode = mode_n, opt = opt_ns },
  { from = "<C-h>", to = "<C-w>h", mode = mode_n, opt = opt_ns, desc = "Go to Left Window" },
  { from = "<C-j>", to = "<C-w>j", mode = mode_n, opt = opt_ns, desc = "Go to Lower Window" },
  { from = "<C-k>", to = "<C-w>k", mode = mode_n, opt = opt_ns, desc = "Go to Upper Window" },
  { from = "<C-l>", to = "<C-w>l", mode = mode_n, opt = opt_ns, desc = "Go to Right Window" },
  -- Resize Window
  { from = "<C-Up>", to = "<CMD>resize +2<CR>", mode = mode_n, opt = opt_ns, desc = "Increase Window Height" },
  { from = "<C-Down>", to = "<CMD>resize -2<CR>", mode = mode_n, opt = opt_ns, desc = "Decrease Window Height" },
  {
    from = "<C-Left>",
    to = "<CMD>vertical resize -2<CR>",
    mode = mode_n,
    opt = opt_ns,
    desc = "Decrease Window Width",
  },
  {
    from = "<C-Right>",
    to = "<CMD>vertical resize +2<CR>",
    mode = mode_n,
    opt = opt_ns,
    desc = "Increase Window Width",
  },

  -- Buffers
  { from = "<S-h>", to = "<CMD>bprevious<CR>", mode = mode_n, opt = opt_ns, desc = "Previous Buffer" },
  { from = "<S-l>", to = "<CMD>bnext<CR>", mode = mode_n, opt = opt_ns, desc = "Next Buffer" },
  { from = "<leader>bb", to = "<CMD>e #<CR>", mode = mode_n, opt = opt_ns, desc = "Last Buffer" },

  -- Terminal
  { from = "<ESC>", to = "<C-\\><C-N>", mode = mode_t, opt = opt_ns, desc = "Return to Terminal-Normal Mode " },
  { from = "jh", to = "<C-\\><C-N>", mode = mode_t, opt = opt_ns },
  { from = "<leader>bd", to = "<C-\\><C-N><C-O>", mode = mode_t, opt = opt_ns, desc = "Close Terminal Buffer" },
}

local function bindkeymaps()
  for _, mapping in ipairs(mappings) do
    local opt = vim.deepcopy(mapping.opt)
    if mapping.desc then
      opt.desc = mapping.desc
    end
    vim.keymap.set(mapping.mode, mapping.from, mapping.to, opt)
  end
end

bindkeymaps()
