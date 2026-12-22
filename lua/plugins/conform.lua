require("conform").setup({
  formatters_by_ft = {
    lua = { "stylua" },
    -- rust = { "rustfmt" },
    javascript = { "prettier" },
    typescript = { "prettier" },
    json = { "perttier" },
    jsonc = { "perttier" },
    html = { "prettier" },
    css = { "prettier" },
    -- go = { "gofmt" },
    python = { "ruff_fix", "ruff_format" },
  },

  format_on_save = {
    lsp_fallback = true,
    timeout_ms = 3000,
  }
})
