return{
	{
		"folke/which-key.nvim",
		event = "VeryLazy",

		opts = {
			delay = 100,
			preset = "helix", -- 可选 classic，modern，helix, false
			spec = { -- 添加分组显示
					--{ "<leader>t", group = " Neotree", icon = "" },
					{ "<leader>f", group = "文件查找", icon = "󰈞" },
					{ "<leader>r", group = "code runner", icon = " "},
					--{ "<leader>t", group = "终端", icon = "" },
					--{ "<leader><tab>", group = "标签栏", icon = "󰓩" },
					--{ "<leader>H", group = " 帮助/历史", icon = "" },
					{ "<leader>s", group = "窗口操作", icon = "" },
					{ "<leader>b", group = "缓冲区操作", icon = "" },
					--{ "<leader>T", group = " 主题切换", icon = "" },
					{ "<leader>c", group = "LSP操作", icon = "" },
					{ "<leader>d", group = "debug", icon = "" },
					--{ "<leader>g", group = "Git操作", icon = "" },
					--{ "<leader>h", group = "Git Hunk/信息", icon = "" },
					--{ "<leader>m", group = "文件标记跳转", icon = "󰃀" },
					{ "<leader>h", group = "光标跳转", icon = "󰩈" },
					--{ "<leader>x", group = "问题查看", icon = "" },
					--{ "<leader>o", group = "专注面板", icon = "" },
					--{ "<leader>p", group = " 文档内容预览(typ/md)", icon = "󰈈" },
					--}, {
					mode = { "n", "v" },
			},
		},

		keys = {
		  {
		    "<leader>?",
		    function()
		      require("which-key").show({ global = false })
		    end,
		    desc = "Buffer Local Keymaps (which-key)",
		  },
		},
	},
}
