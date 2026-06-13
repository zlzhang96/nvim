-- conform.nvim: additional formatters (lua/sh already set by LazyVim)
return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        java = { "google-java-format" },
        bash = { "shfmt" },
      },
    },
  },
}
