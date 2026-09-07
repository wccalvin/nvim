vim.g.mapleader = " "
local keymap = vim.keymap.set
-- Helper for LSP keymaps
local function lsp_opts(buffer, desc)
	return {
		buffer = buffer,
		desc = desc,
	}
end
-- General keymaps
keymap("n", "<leader>w", "<cmd>w<CR>", {
	desc = "Save",
})
keymap("n", "<leader>W", "<cmd>wa<CR>", {
	desc = "Save All",
})
keymap("n", "<leader>x", "<cmd>wq<CR>", {
	desc = "Save and Quit",
})
keymap("n", "<leader>q", "<cmd>q<CR>", {
	desc = "Quit",
})
keymap("n", "<leader>Q", "<cmd>q!<CR>", {
	desc = "Force Quit",
})
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", {
	desc = "Clear Search Highlight",
})
keymap("i", "jk", "<Esc>", {
	desc = "Exit Insert Mode",
})
-- format on save
vim.keymap.set({ "n", "v" }, "<leader>cf", function()
	require("conform").format({ lsp_fallback = true })
end, { desc = "Format buffer/selection" })
-- run c++
vim.keymap.set("n", "<leader>cc", function()
	require("config.cpp").build_run()
end, {
	desc = "C++ Build and Run",
})
vim.keymap.set("n", "<leader>cb", function()
	require("config.cpp").build()
end, {
	desc = "C++ Build",
})
vim.keymap.set("n", "<leader>cr", function()
	require("config.cpp").run()
end, {
	desc = "C++ Run",
})
-- Window navigation (avoids the Ctrl+h/backspace conflict some terminals have)
keymap("n", "<C-h>", "<C-w>h", { desc = "Move to window left" })
keymap("n", "<C-j>", "<C-w>j", { desc = "Move to window below" })
keymap("n", "<C-k>", "<C-w>k", { desc = "Move to window above" })
keymap("n", "<C-l>", "<C-w>l", { desc = "Move to window right" })
-- Splitting
keymap("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
keymap("n", "<leader>ss", "<C-w>s", { desc = "Split window horizontally" })
keymap("n", "<leader>sq", "<C-w>c", { desc = "Close window" })
keymap("n", "<leader>so", "<C-w>o", { desc = "Close all other windows" })
-- Resize splits
keymap("n", "<leader>sH", "<cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
keymap("n", "<leader>sL", "<cmd>vertical resize +2<CR>", { desc = "Increase window width" })
keymap("n", "<leader>sJ", "<cmd>resize -2<CR>", { desc = "Decrease window height" })
keymap("n", "<leader>sK", "<cmd>resize +2<CR>", { desc = "Increase window height" })
-- Move selected lines up/down in visual mode
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
-- Keep cursor centered when scrolling/jumping search results
keymap("n", "<C-d>", "<C-d>zz", { desc = "Scroll down, keep centered" })
keymap("n", "<C-u>", "<C-u>zz", { desc = "Scroll up, keep centered" })
keymap("n", "n", "nzzzv", { desc = "Next search result, centered" })
keymap("n", "N", "Nzzzv", { desc = "Previous search result, centered" })
-- Paste in visual mode without yanking the replaced text
keymap("v", "p", '"_dP', { desc = "Paste without yanking replaced text" })
-- telescope fuzzy find
keymap("n", "<leader>fF", function()
	require("telescope.builtin").current_buffer_fuzzy_find()
end, { desc = "Fuzzy find in current buffer" })
-- LSP keymaps (only active when an LSP attaches)
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local telescope = require("telescope.builtin")
		-- Navigation
		keymap("n", "gd", telescope.lsp_definitions, lsp_opts(args.buf, "Go to Definition"))
		keymap("n", "gr", telescope.lsp_references, lsp_opts(args.buf, "Find References"))
		keymap("n", "gi", telescope.lsp_implementations, lsp_opts(args.buf, "Go to Implementation"))
		-- Documentation
		keymap("n", "K", vim.lsp.buf.hover, lsp_opts(args.buf, "Hover Documentation"))
		-- Refactoring
		keymap("n", "<leader>rn", vim.lsp.buf.rename, lsp_opts(args.buf, "Rename Symbol"))
		keymap("n", "<leader>ca", vim.lsp.buf.code_action, lsp_opts(args.buf, "Code Action"))
		-- Diagnostics
		keymap("n", "[d", vim.diagnostic.goto_prev, lsp_opts(args.buf, "Previous Diagnostic"))
		keymap("n", "]d", vim.diagnostic.goto_next, lsp_opts(args.buf, "Next Diagnostic"))
		keymap("n", "<leader>d", vim.diagnostic.open_float, lsp_opts(args.buf, "Line Diagnostics"))
	end,
})
