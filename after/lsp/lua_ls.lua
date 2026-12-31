return {
  settings = {
    Lua =
    {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = {
          vim.env.VIMRUNTIME,
          vim.fn.stdpath("data") .. "/lazy/nvim-cmp",
        },
        checkThirdParty = false
      },
      hint = { enable = true },
    },
  },
}
