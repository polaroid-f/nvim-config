-- 1. <leader>hw 跳到目标 word 处
-- 2. <leader>hc 跳到目标字符处
-- 3. <leader>hl 跳到目标行的开始处
-- 4. <leader>hp 跳到 pattern 处
return{
	{
		'smoka7/hop.nvim',
		version = "*",
		opts = {
			keys = 'etovxqpdygfblzhckisuran'
		},
		keys = {
			{
			    "<leader>hw",
			    "<cmd>HopWord<CR>",
			    desc = "Hop Word",
			},
			{
			    "<leader>hc",
			    "<cmd>HopChar1<CR>",
			    desc = "Hop Char1",
			},
			{
			    "<leader>hl",
			    "<cmd>HopLineStart<CR>",
			    desc = "Hop Line Start",
			},
			{
			    "<leader>hp",
			    "<cmd>HopPattern<CR>",
			    desc = "Hop Pattern",
			},
		},
		
			}
		}
