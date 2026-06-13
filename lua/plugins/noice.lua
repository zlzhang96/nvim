-- noice.nvim: LSP hover / signature help border (rendered by noice, not LSP handlers)
return {
  {
    "folke/noice.nvim",
    opts = {
      views = {
        hover = {
          border = { style = "rounded" },
          position = { row = 2, col = 2 },
          -- FloatBorder color: NoicePopupBorder (defined by colorscheme)
          win_options = { winhighlight = { Normal = "NoicePopup", FloatBorder = "WarningMsg" } },
        },
      },
    },
  },
}
