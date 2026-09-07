return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",

    build = ":TSUpdate",

    event = {
      "BufReadPost",
      "BufNewFile",
    },

    opts = {
      ensure_installed = {
        "c",
        "cpp",
        "lua",
        "vim",
        "vimdoc",
        "bash",
        "json",
        "cmake",
      },

      highlight = {
        enable = true,
      },

      indent = {
        enable = true,
      },
    },
  },
}
