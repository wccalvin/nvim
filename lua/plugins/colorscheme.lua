return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,

    opts = {
      -- Available styles:
      --   storm
      --   moon
      --   night
      --   day
      style = "night",
    },
  },

  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,

    opts = {
      -- Available flavours:
      --   latte      (light)
      --   frappe
      --   macchiato
      --   mocha
      flavour = "mocha",

      integrations = {
        telescope = true,
      },
    },
  },
}
