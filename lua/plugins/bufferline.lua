return {
  "akinsho/bufferline.nvim",
  version = "*",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VeryLazy",
  opts = {
    options = {
      separator_style = "thin",
      indicator = { style = "icon", icon = "▎" },
      diagnostics = "nvim_lsp",
      modified_icon = "●",
      show_buffer_close_icons = true,
      show_close_icon = false,
      offsets = {
        { filetype = "neo-tree", text = "Explorer", separator = true },
      },
    },
  },
}
