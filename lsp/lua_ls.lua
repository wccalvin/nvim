return {
	cmd = { "lua-language-server" },

	filetypes = {
		"lua",
	},

	root_markers = {
		".luarc.json",
		".luarc.jsonc",
		".stylua.toml",
		".git",
	},

	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},

			diagnostics = {
				globals = {
					"vim",
				},
			},

			workspace = {
				library = {
					vim.env.VIMRUNTIME,
				},
			},

			telemetry = {
				enable = false,
			},
		},
	},
}
