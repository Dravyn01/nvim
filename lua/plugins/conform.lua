return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      rust = { "rustfmt" },
      json = { "perttier" },
      go = { "gofmt" },
      toml = { "taplo" },
      -- javascript = { "prettier" },
      -- typescript = { "prettier" },
      -- html = { "prettier" },
      -- css = { "prettier" },
      -- python = { "ruff_fix", "ruff_format" },
    },

    format_on_save = {
      lsp_fallback = true,
      -- timeout_ms = 3000,
    }
  }
}
