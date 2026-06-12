-- Additional mason tools
-- LazyVim v8 already ensures: stylua (Lua formatter), shfmt (shell formatter)
-- Add any extra formatters, linters, or debuggers here.

return {
  {
    "williamboman/mason.nvim",
    opts = {
      ensure_installed = {
        -- Shell script linting
        "shellcheck",
      },
    },
  },
}
