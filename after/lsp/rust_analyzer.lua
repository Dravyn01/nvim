return {
  settings = {
    ["rust-analyzer"] =
    {
      inlayHints =
      {
        typeHints = { enable = true },
        parameterHints = { enable = true },
        chainingHints = { enable = true },
        closingBraceHints = { enable = true, minLines = 25 },
      },
      check = { command = "clippy" },
    },
  },
}
