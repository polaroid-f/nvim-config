--1. <leader>a 和 <leader>A 分别是与前面和后面的参数交换位置
--2. 在 v 模式下，am 选中整个函数，im 只选中函数内部，不包含声明和外围花括号，并且还不包含空格
--3. 在 v 模式下，ac 和 ic 则是类对象
--4. 在 v 模式下，as 选择光标所在的局部作用域
--5. 跳转模式下的规则，[ 表示向上跳转，] 表示向下跳转
--                     f 表示函数开头，F 表示函数结尾
--                     c 表示类开始，  C 表示类结尾
--                     o 表示循环，s 表示局部作用域，z 表示折叠域
--                     
return{
	{

		'nvim-treesitter/nvim-treesitter',
		lazy = false, -- not supporting lazy-doing
		build = ':TSUpdate',

		config = function()

			require("nvim-treesitter").install({"c", "java", "cpp", "python"})

		end,

	},
	{
		"nvim-treesitter/nvim-treesitter-context", -- 在编辑器顶部显示当前光标所在位置的代码上下文，滚动到函数内部能看到处于哪个函数中

    	config = function()
			require("treesitter-context").setup({
				enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
				max_lines = 0, -- How many lines the window should span. Values <= 0 mean no limit.
				min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
    	    	line_numbers = true,
    	    	multiline_threshold = 20, -- Maximum number of lines to show for a single context
    	    	trim_scope = "outer", -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
    	    	mode = "cursor", -- Line used to calculate context. Choices: 'cursor', 'topline'
    	    	-- Separator between context and content. Should be a single character string, like '-'.
    	    	-- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
    	    	separator = nil,
    	    	zindex = 20, -- The Z-index of the context window
    	    	on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
			})
    	end,

    	dependencies = {
    	  { "nvim-treesitter/nvim-treesitter" },
    	},
	},
	{
		"nvim-treesitter/nvim-treesitter-textobjects",
		branch = "main",

		init = function()
			vim.g.no_plugin_maps = true
		end,

		config = function()
			
			require("nvim-treesitter-textobjects").setup({

				select = {
					--自动向前寻找匹配的代码对象
					lookahead = true,
					-- 设置不同代码对象的选择模式
					selection_modes = {
						['@parameter.outer'] = 'v', -- charwise
						['@function.outer'] = 'V', -- linewise
					},
					--是否包含周围空白
					include_surrounding_whitespace = false,
				},

				move = {
					set_jumps = true,
				},
			})
		end,

		-- 选择区域，o 是操作符等待模式，比如先按 d ，可以后跟 am 则删除整个函数
		vim.keymap.set({ "x", "o" }, "af", function()
			require "nvim-treesitter-textobjects.select".select_textobject("@function.outer", "textobjects")
		end, {desc = "select outer function"}),
		vim.keymap.set({ "x", "o" }, "if", function()
			require "nvim-treesitter-textobjects.select".select_textobject("@function.inner", "textobjects")
		end, {desc = "select inner function"}),
		vim.keymap.set({ "x", "o" }, "ac", function()
			require "nvim-treesitter-textobjects.select".select_textobject("@class.outer", "textobjects")
		end, {desc = "select outer class"}),
		vim.keymap.set({ "x", "o" }, "ic", function()
			require "nvim-treesitter-textobjects.select".select_textobject("@class.inner", "textobjects")
		end, {desc = "select inner class"}),
		vim.keymap.set({ "x", "o" }, "as", function()
			require "nvim-treesitter-textobjects.select".select_textobject("@local.scope", "locals")
		end, {desc = "select local scope"}),

		
		-- 交换函数变量位置
		vim.keymap.set("n", "<leader>a", function()
			require("nvim-treesitter-textobjects.swap").swap_next "@parameter.inner"
		end, {desc = "swap next parameter"}),
		vim.keymap.set("n", "<leader>A", function()
			require("nvim-treesitter-textobjects.swap").swap_previous "@parameter.inner"
		end, {desc = "swap previous parameter"}),

		-- 跳转
		vim.keymap.set({ "n", "x", "o" }, "]f", function()
			require("nvim-treesitter-textobjects.move").goto_next_start("@function.outer", "textobjects")
		end, {desc = "move to start of next function"}),
		vim.keymap.set({ "n", "x", "o" }, "]c", function()
			require("nvim-treesitter-textobjects.move").goto_next_start("@class.outer", "textobjects")
		end, {desc = "move to start of next class"}),
		-- You can also pass a list to group multiple queries.
		vim.keymap.set({ "n", "x", "o" }, "]o", function()
			require("nvim-treesitter-textobjects.move").goto_next_start({"@loop.inner", "@loop.outer"}, "textobjects")
		end, {desc = "move to start of next loop"}),
		-- You can also use captures from other query groups like `locals.scm` or `folds.scm`
		vim.keymap.set({ "n", "x", "o" }, "]s", function()
			require("nvim-treesitter-textobjects.move").goto_next_start("@local.scope", "locals")
		end, {desc = "move to start of next scope"}),
		vim.keymap.set({ "n", "x", "o" }, "]z", function()
			require("nvim-treesitter-textobjects.move").goto_next_start("@fold", "folds")
		end, {desc = "move to start of next fold"}),
		
		vim.keymap.set({ "n", "x", "o" }, "]F", function()
			require("nvim-treesitter-textobjects.move").goto_next_end("@function.outer", "textobjects")
		end, {desc = "move to end of function"}),
		vim.keymap.set({ "n", "x", "o" }, "]C", function()
			require("nvim-treesitter-textobjects.move").goto_next_end("@class.outer", "textobjects")
		end, {desc = "move to end of next class"}),
		
		vim.keymap.set({ "n", "x", "o" }, "[f", function()
			require("nvim-treesitter-textobjects.move").goto_previous_start("@function.outer", "textobjects")
		end, {desc = "move to start of previous function"}),
		vim.keymap.set({ "n", "x", "o" }, "[c", function()
			require("nvim-treesitter-textobjects.move").goto_previous_start("@class.outer", "textobjects")
		end, {desc = "move to start of previous class"}),
		
		vim.keymap.set({ "n", "x", "o" }, "[F", function()
			require("nvim-treesitter-textobjects.move").goto_previous_end("@function.outer", "textobjects")
		end, {desc = "move to end of previous function"}),
		vim.keymap.set({ "n", "x", "o" }, "[C", function()
			require("nvim-treesitter-textobjects.move").goto_previous_end("@class.outer", "textobjects")
		end, {desc = "move to end of previous class"}),

	
	}
}
