return {
	"folke/which-key.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	event = "VeryLazy",
	init = function()
		vim.o.timeout = true
		vim.o.timeoutlen = 300
	end,
	opts = {
		preset = "modern",
		spec = {
			{ "<localleader>s", group = "Surround" },
			{ "<localleader>o", group = "Obsidian" },
			{ "<localleader>m", group = "Markdown" },
			{ "<leader>a", group = "Term Send Stuff" },
			{ "<leaser>s", group = "Flash" },
			{ "\\", group = "Local leader" },
		},
	},
}
