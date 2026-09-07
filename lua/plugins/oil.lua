return {
	{
		"stevearc/oil.nvim",
		lazy = false,
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		keys = {
			{
				"<leader>e",
				"<cmd>Oil --float<CR>",
				desc = "File Explorer",
			},
		},
		opts = {
			default_file_explorer = true,

			delete_to_trash = true,
			skip_confirm_for_simple_edits = true,

			view_options = {
				show_hidden = true,
			},
		},
	},
}
