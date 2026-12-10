-- blink 会默认搜索 nvim 中的 snippets 文件夹，可以在该文件夹下自行创建对应语言的 json 文件
-- {
--    "For Loop": {
--        "prefix": "fori",
--        "body": [
--            "for (int ${1:i} = 0; ${1:i} < ${2:n}; ${1:i}++) {",
--            "    $0",
--            "}"
--        ],
--        "description": "C for loop"
--    }
-- }
-- 1. tab 键往下移动，<S-Tab> 往上移动，并且 <enter> 键选中

return{
	{
		'saghen/blink.cmp',
		-- optional: provides snippets for the snippet source
		dependencies = { 'rafamadriz/friendly-snippets' },
	
		-- use a release tag to download pre-built binaries
		version = '1.*',
	
		---@module 'blink.cmp'
		---@type blink.cmp.Config
		
		opts = {
			-- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
	    	-- 'super-tab' for mappings similar to vscode (tab to accept)
	    	-- 'enter' for enter to accept
	    	-- 'none' for no mappings
	    	--
			-- All presets have the following mappings:
	    	-- C-space: Open menu or open docs if already open
	    	-- C-n/C-p or Up/Down: Select next/previous item
	    	-- C-e: Hide menu
	    	-- C-k: Toggle signature help (if signature.enabled = true)
	    	--
	    	-- See :h blink-cmp-config-keymap for defining your own keymap
			keymap = { 
				preset = 'default', 
				

				["<CR>"] = { "accept", "fallback" },
				["<Tab>"] = { "select_next", "fallback" },
				["<S-Tab>"] = { "select_prev", "fallback" },
				-- <c-e> 关闭菜单窗口
				--["<Esc>"] = { "hide", "fallback" },
			},

	
	    	appearance = {
				-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
				-- Adjusts spacing to ensure icons are aligned
				nerd_font_variant = 'mono',
	    	},
	
			-- (Default) Only show the documentation popup when manually triggered
	    	completion = { 
				menu = {
					auto_show = true,
				},
				documentation = {
					auto_show = true,
					auto_show_delay_ms = 500,
				},
				
				list = {
					selection = {
						preselect = true,
						auto_insert = true,
					},
				},
			},
	
			
			-- Default list of enabled providers defined so that you can extend it
	    	-- elsewhere in your config, without redefining it, due to `opts_extend`
	    	sources = {
				default = { 'lsp', 'snippets', 'path', 'buffer' },
	    	},

			signature = {
				enabled = true,
			},
	
			-- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
	    	-- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
	    	-- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
	    	--
	    	-- See the fuzzy documentation for more information
	    	fuzzy = { implementation = "lua" }
		},
		opts_extend = { "sources.default" }
	}
}
