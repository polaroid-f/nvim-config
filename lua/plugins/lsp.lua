return{
	{
		"neovim/nvim-lspconfig",

		config = function()

			-- python
			vim.lsp.config("basedpyright",{})

			-- c/c++
			vim.lsp.config("clangd", {
				capabilities = {
					offsetEncoding = { "utf-8", "utf-16" },
    				textDocument = {
						completion = {
						editsNearCursor = true
						},
    				},
				},
				
			})

			--java
			vim.lsp.config("jls", {})

			-- 启用 lsp
			vim.lsp.enable({
				"basedpyright",
				"clangd",
				"jls",
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(ev)
					local opts = { buffer = ev.buf }

					vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)

					vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)

					vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
				end,
			})

		end,


	}
}
