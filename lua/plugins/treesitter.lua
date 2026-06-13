-- tree-sitter: force gcc (mingw) on Windows, default cl.exe not available
return {
  {
    "nvim-treesitter/nvim-treesitter",
    init = function()
      vim.env.CC = "gcc"
    end,
  },
}
