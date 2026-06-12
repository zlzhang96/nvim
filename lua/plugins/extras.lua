-- LazyVim language extras
-- These are maintained by the LazyVim project and kept up to date.
-- Enable extras by uncommenting below, OR run :LazyExtras to enable/disable interactively.
--
-- Available extras (partial list):
--   lang.python     -- pyright + ruff + venv-selector + neotest + dap
--   lang.typescript -- vtsls + treesitter + formatting (prettier)
--   lang.json       -- jsonls + schemastore + json treesitter
--   lang.markdown   -- marksman + markdownlint
--   lang.rust       -- rust-analyzer + rustaceanvim
--   lang.go         -- gopls + go treesitter + goimports
--   lang.yaml       -- yamlls + yaml treesitter
--   lang.docker     -- dockerls + dockerfile treesitter
--   ui.mini-starter -- mini.starter start screen (replaces alpha)
--   See all: https://www.lazyvim.org/extras

return {
  -- Python: pyright + ruff + venv-selector + neotest + dap-python
  -- { import = "lazyvim.plugins.extras.lang.python" },

  -- TypeScript/JavaScript: vtsls + prettier formatting + tsx treesitter
  -- { import = "lazyvim.plugins.extras.lang.typescript" },

  -- JSON: jsonls + schemastore auto-completion
  -- { import = "lazyvim.plugins.extras.lang.json" },

  -- Markdown: marksman LSP + markdownlint
  -- { import = "lazyvim.plugins.extras.lang.markdown" },

  -- YAML: yamlls + YAML treesitter
  -- { import = "lazyvim.plugins.extras.lang.yaml" },
}
