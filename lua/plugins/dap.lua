return{
	{
		"mfussenegger/nvim-dap",

		dependencies = {
			{
				"theHamsta/nvim-dap-virtual-text",
				opts={
					enabled = true,
					enabled_commands = true,
            		highlight_changed_variables = true,
            		highlight_new_as_changed = false,
            		show_stop_reason = true,
            		commented = false,
            		only_first_definition = true,
            		all_references = false,
            		clear_on_continue = false,
            		virt_text_pos = "eol",
            		all_frames = false,
            		virt_lines = false,	
				},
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
			
			-- 断点图标
			vim.fn.sign_define("DapBreakpoint", {
			    text = "●",
			    texthl = "DapBreakpoint",
			})
			vim.api.nvim_set_hl(0, "DapBreakpoint", {
				fg = "#E51400",
			})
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

		config = function()

			local dap = require("dap")
        	local dapui = require("dapui")

        	dapui.setup()

        	-- 启动调试时自动打开界面
        	dap.listeners.after.event_initialized["dapui_config"] = function()
        	    dapui.open()
        	end

        	-- 调试终止时自动关闭界面
        	dap.listeners.before.event_terminated["dapui_config"] = function()
        	    dapui.close()
        	end

        	-- 程序退出时自动关闭界面
        	dap.listeners.before.event_exited["dapui_config"] = function()
        	    dapui.close()
        	end

        	-- 手动打开或关闭调试界面
        	vim.keymap.set("n", "<leader>du", function()
        	    dapui.toggle()
        	end, { desc = "DAP: Toggle UI" })

		end,
	},

}
