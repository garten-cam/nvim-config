return {
	"rcarriga/nvim-dap-ui",
	dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
	keys = {
		{
			"<leader>du",
			function()
				require("dapui").toggle()
			end,
			desc = "DAP UI toggle",
		},
		{
			"<leader>dr",
			function()
				require("dapui").open()
			end,
			desc = "DAP UI open",
		},
		{
			"<leader>de",
			function()
				require("dapui").eval()
			end,
			desc = "DAP eval",
			mode = { "n", "v" },
		},
	},
	opts = {},
}
