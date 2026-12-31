return {
  -- themes
  -- { "folke/tokyonight.nvim", opts = { transparent = true } },
  -- { "sainnhe/sonokai",       opts = { transparent = true } },
  -- { "morhetz/gruvbox",       opts = { transparent = true } },
  -- { "shaunsingh/nord.nvim",  opts = { transparent = true } },
  { "ntk148v/habamax.nvim",  dependencies = { "rktjmp/lush.nvim" } },
  { "rebelot/kanagawa.nvim", opts = { transparent = true } },
  { "Mofiqul/vscode.nvim",   opts = { transparent = true } },

  -- error lens
  { "folke/trouble.nvim",    config = function() require("trouble").setup {} end },

  -- warning/err/doc too tip
  { 'nvimdev/lspsaga.nvim',  config = function() require('lspsaga').setup {} end },

  -- auto () [] {}
  { "windwp/nvim-autopairs", config = function() require("nvim-autopairs").setup {} end },
}
