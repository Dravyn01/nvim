return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason-lspconfig.nvim",
    "williamboman/mason.nvim",
    "hrsh7th/cmp-nvim-lsp",
  },
  config = function()
    require("mason").setup()
    require("mason-lspconfig").setup({
      ensure_installed = {
        "rust_analyzer",
        "lua_ls",
        "clangd",
        "ts_ls",
        -- "html",
        -- "emmet_ls",
        "pyright",
        "ruff",
        "powershell_es",
      },
    })

    local ok, cmp_lsp = pcall(require, "cmp_nvim_lsp")
    if ok then
      vim.lsp.config("*", {
        capabilities = cmp_lsp.default_capabilities(),
      })
    end

    vim.lsp.enable({
      "lua_ls",
      "clangd",
      "ts_ls",
      "html",
      "emmet_ls",
      -- "basedpyright",
      "pyright",
      "ruff",
      "powershell_es",
      "rust_analyzer",
    })
  end,
}
