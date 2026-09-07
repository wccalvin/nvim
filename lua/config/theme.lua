local M = {}

M.current = "tokyonight"

function M.setup()
  vim.cmd.colorscheme(M.current)
end

return M
