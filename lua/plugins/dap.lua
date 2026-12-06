return {
	"mfussenegger/nvim-dap",
	event = "VeryLazy",
	dependencies = {
		{
			"kdheepak/nvim-dap-julia",
			config = function()
				local dap_julia = require("nvim-dap-julia")
				local dap_env = vim.fn.expand("~/.julia/environments/dap-env")

				dap_julia.setup({
					configurations = {
						julia = {
							{
								type = "julia",
								name = "Debug julia executable",
								request = "launch",
								program = "${file}",
								exitAfterTaskReturns = false,
								debugAutoInterpretAllModules = false,
								stopOnEntry = true,
								args = {},
								project = "${workspaceFolder}",
							},
						},
					},
					adapters = {
						julia = {
							executable = {
								command = "julia",
								args = {
									"--project=" .. dap_env,
									dap_julia.get_debugger_script(),
									"${port}",
								},
							},
						},
					},
				})
			end,
		},
		"nvim-neotest/nvim-nio",
		{
			"theHamsta/nvim-dap-virtual-text",
			config = function()
				require("nvim-dap-virtual-text").setup({
					virt_text_pos = "eol",
					all_references = true,
					only_first_definition = false,
					display_callback = function(variable, buf, stackframe, node, options)
						for _, v in ipairs(vim.split(variable.value, "\n")) do
							if #v > 0 then
								return " = " .. v:sub(1, 80)
							end
						end
						return nil -- multi-line empty value: skip
					end,
				})
			end,
		},
	},
}
