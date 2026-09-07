return {
  {
    "stevearc/conform.nvim",

    event = {
      "BufWritePre",
    },

    opts = {
      formatters_by_ft = {
        c = {
          "clang_format",
        },

        cpp = {
          "clang_format",
        },

        lua = {
          "stylua",
        },

        rust = {
          "rustfmt",
        },

        python = {
          "ruff_format",
        },

        javascript = {
          "prettier",
        },

        javascriptreact = {
          "prettier",
        },

        typescript = {
          "prettier",
        },

        typescriptreact = {
          "prettier",
        },
      },

      format_on_save = {
        timeout_ms = 1000,
        lsp_fallback = true,
      },
    },
  },
}
