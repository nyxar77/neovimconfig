require("lz.n").load({
	{
		"luau-lsp.nvim",
		ft = { "luau" },
		cmd = { "LuauLsp" },
		before = function()
			vim.cmd.packadd("plenary.nvim")
		end,
		after = function()
			require("luau-lsp").setup({
				platform = {
					type = "roblox",
				},
				sourcemap = {
					enabled = true,
					autogenerate = true,
					rojo_project_file = "default.project.json",
					sourcemap_file = "sourcemap.json",
				},
				types = {
					roblox_security_level = "PluginSecurity",
				},
			})
		end,
	},
})
