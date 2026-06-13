-- Color highlighter: shows hex colors (#RRGGBB) as background color in editor
return {
  "norcalli/nvim-colorizer.lua",
  event = "VeryLazy",
  config = function()
    require("colorizer").setup({ "*" }, {
      RGB = false,
      RRGGBB = true,
      RRGGBBAA = true,
      mode = "background",
    })
  end,
}
