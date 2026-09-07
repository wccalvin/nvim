return {
	{
		"Civitasv/cmake-tools.nvim",

		dependencies = {
			"stevearc/overseer.nvim",
		},

		opts = {
			cmake_build_directory = "build",
			cmake_generate_options = {
				"-G",
				"Ninja",
			},
		},
	},
}
