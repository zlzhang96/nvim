-- Additional mason tools
-- Add any extra formatters, linters, or debuggers here.

return {
  {
    "mason-org/mason.nvim",
    opts = {
      ensure_installed = {
        -- Shell script linting
        "shellcheck",
        -- Formatters
        "google-java-format",
      },
    },
  },
}
