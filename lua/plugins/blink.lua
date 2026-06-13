-- blink.cmp: completion menu border, documentation window border, signature help border
return {
  {
    "saghen/blink.cmp",
    opts = {
      completion = {
        -- menu = { border = "single", winhighlight = "Normal:BlinkCmpMenu,FloatBorder:ErrorMsg,CursorLine:BlinkCmpMenuSelection,Search:None" },
        menu = { border = "single" },
        documentation = { window = { border = "single" } },
      },
      signature = { window = { border = "single" } },
    },
  },
}
