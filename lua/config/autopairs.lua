local M = {}

function M.setup(npairs)
  local Rule = require("nvim-autopairs.rule")
  local cond = require("nvim-autopairs.conds")

  local brackets = {
    { "(", ")" },
    { "[", "]" },
    { "{", "}" },
  }

  npairs.add_rules({
    Rule(" ", " ")
      :with_pair(function(opts)
        local pair = opts.line:sub(opts.col - 1, opts.col)

        return vim.tbl_contains({
          "()",
          "[]",
          "{}",
        }, pair)
      end)
      :with_move(cond.none())
      :with_cr(cond.none())
      :with_del(function(opts)
        local col = vim.api.nvim_win_get_cursor(0)[2]
        local context = opts.line:sub(col - 1, col + 2)

        return vim.tbl_contains({
          "(  )",
          "[  ]",
          "{  }",
        }, context)
      end),
  })

  for _, bracket in ipairs(brackets) do
    npairs.add_rules({
      Rule(bracket[1] .. " ", " " .. bracket[2])
        :with_pair(cond.none())
        :with_move(function(opts)
          return opts.char == bracket[2]
        end)
        :with_del(cond.none())
        :use_key(bracket[2]),
    })
  end
end

return M
