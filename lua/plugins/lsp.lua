-- LSP server configuration
-- Servers listed here are automatically installed (via mason) and configured (via lspconfig).
-- For language-specific extras (Python, TypeScript, etc.), see extras.lua or run :LazyExtras

return {
  -- Python: pyright (type checking + intellisense)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        pyright = {},
      },
    },
  },

  -- Add more servers here. Examples:
  -- {
  --   "neovim/nvim-lspconfig",
  --   opts = {
  --     servers = {
  --       rust_analyzer = {},
  --       gopls = {},
  --       bashls = {},
  --     },
  --   },
  -- },
}
