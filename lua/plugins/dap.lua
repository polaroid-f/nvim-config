return{
	{
		"mfussenegger/nvim-dap",

		dependencies = {
			{
				"theHamsta/nvim-dap-virtual-text",
			},

		},

		keys = {
			{
				"<F5>",
				function()
					require("dap").continue()
				end,
				desc = "Debug:continue",
			},

			{
				"<F10>",
				function()
					require("dap").step_over()
				end,
				desc = "Debug:step_over",
			},

			{
				"<F11>",
				function()
					require("dap").step_into()
				end,
				desc = "Debug: step_into",
			},

			{
				"<F12>",
				function()
					require("dap").step_out()
				end,
				desc = "Debug:step_out",
			},

			{
				"<leader>db",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Debug: toggle_breakpoint",
			},
			{
                "<leader>dB",
                function()
                    require("dap").set_breakpoint(
                        vim.fn.input("Breakpoint condition: ")
                    )
                end,
                desc = "Debug: Conditional breakpoint",
            },

            {
                "<leader>dr",
                function()
                    require("dap").repl.open()
                end,
                desc = "Debug: Open REPL",
            },

            {
                "<leader>dt",
                function()
                    require("dap").terminate()
                end,
                desc = "Debug: Terminate",
            },
            {
                "<leader>dd", "<cmd>DapClearBreakpoints<cr>", desc = "Debug: Terminate",
            },

		},

		--c/c++ config
		config = function()
			local dap = require("dap")
			
			-- 配置 gdb 调试适配器
			dap.adapters.gdb = {
				type = "executable",
				command = "gdb",
				args = {
					"--interpreter=dap",
					"--eval-command",
					"set print pretty on",
				},
			}

			-- c 语言调试配置
			dap.configurations.c = {
				{
                    name = "Launch GDB",
                    type = "gdb",
                    request = "launch",

                    program = function()
                        return vim.fn.input(
                            "Path to executable: ",
                            vim.fn.getcwd() .. "/",
                            "file"
                        )
                    end,

                    cwd = "${workspaceFolder}",
                    stopAtBeginningOfMainSubprogram = false,
                },
			}

			dap.configurations.cpp = vim.deepcopy(dap.configurations.c)

		end,
			

	},
	
	-- python
	{
		"mfussenegger/nvim-dap-python",

		dependencies = {
			"mfussenegger/nvim-dap",
		},



		keys = {
			{
				"<leader>dm", function()
								require("dap-python").test_method()
							  end,
				mode = "n",
				silent = true,
				desc = "Debug test method"
			},

			{
				"<leader>dc", function()
								require("dap-python").test_class()
							  end,
				mode = "n",
				silent = true,
				desc = "Debug test class"
			},

			{
			    "<leader>ds",
			    "<Esc>:lua require('dap-python').debug_selection()<CR>",
			    mode = "v",
			    silent = true,
			    desc = "Debug selection",
			},
		},

	},

	-- dap-ui
	{
		"rcarriga/nvim-dap-ui",
		dependencies = {
			"mfussenegger/nvim-dap", 
			"nvim-neotest/nvim-nio",
		},	
	},

}
