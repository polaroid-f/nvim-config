--1. 在预览窗口中用 <C-u> 和 <C-d> 进行上下移动
--2. 在预览窗口中用 <C-f> 和 <C-k> 进行左右移动
--3. 在搜索窗口用 <M-f> 和 <M-k> 进行左右移动（防止文件名太长无法看全）


return{ 
	{
		'nvim-telescope/telescope.nvim', version = '*',
    	dependencies = {
    	    'nvim-lua/plenary.nvim',
    	    -- optional but recommended
			'nvim-tree/nvim-web-devicons',   	    
			{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    	},

		--local builtin = require('telescope.builtin'),
		--vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
		--vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
		--vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
		--vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
		keys = {
			{	"<leader>ff",
				function()
					require("telescope.builtin").find_files()
				end,
				desc = "Telescope find files",
			},

			{	"<leader>fg",
				function()
					require("telescope.builtin").live_grep()
				end,
				desc = "Telescope live grep",
			},

			{	"<leader>fb",
				function()
					require("telescope.builtin").buffers()
				end,
				desc = "Telescope buffers",
			},

			{	"<leader>fh",
				function()
					require("telescope.builtin").help_tags()
				end,
				desc = "Telescope help tags",
			},
			
			{	"<leader>fs",
				function()
					require("telescope.builtin").lsp_document_symbols()
				end,
				desc = "lsp document symbols search",
			},

			{
				"<leader>fr",
				function()
					require("telescope.builtin").oldfiles()
				end,
				desc = "search in old files",
			},
		}

	}
}
