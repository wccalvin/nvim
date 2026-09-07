return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",

    opts = {
      check_ts = true,
    },

    config = function(_, opts)
      local npairs = require("nvim-autopairs")

      npairs.setup(opts)

      require("config.autopairs").setup(npairs)
    end,
  },
}
