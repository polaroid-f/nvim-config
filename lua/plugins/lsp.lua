--1. gd 跳转到变量定义，gD 跳转到声明处，gr 引用，gi 跳转到 implementation 处，gt 跳转到类型定义处
--2. K 打开函数定义，<leader>k 打开函数参数签名信息
--3. <leader>ca 查看当前位置可以执行的代码操作，<leader>cr 重命名变量
--4. <leader>e 查看光标处的诊断信息，<leader>q 打开当前代码所有报错信息
--5. [d 去上一个报错信息的地方，]d 去下一个报错信息处
return{
	{
		"neovim/nvim-lspconfig",

		--dependencies = { 
		--	"saghen/blink.cmp"
		--
		--},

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
			-- java 对应语言服务器是手动下载的
			vim.lsp.config("jdtls", {
				cmd = {
					"python",
					"D:/jdtls/jdt-language-server-1.64.0-202612071418/bin/jdtls",
				},
			})


			-- 启用 lsp
			vim.lsp.enable({
				"basedpyright",
				"clangd",
				"jdtls",
			})

			vim.api.nvim_create_autocmd("LspAttach", {
				callback = function(ev)
					
					vim.keymap.set("n", "gd", vim.lsp.buf.definition, {buffer = ev.buf, desc = "Go to definition"})
					vim.keymap.set("n", "gD", vim.lsp.buf.declaration, {buffer = ev.buf, desc = "Go to declaration"})
					vim.keymap.set("n", "gr", vim.lsp.buf.references, {buffer = ev.buf, desc = "References"})
					vim.keymap.set("n", "gi", vim.lsp.buf.implementation, {buffer = ev.buf, desc = "Implementation"})
					vim.keymap.set("n", "gt", vim.lsp.buf.type_definition, {buffer = ev.buf, desc = "Type definition"})

					-- 打开函数的对应文档
					vim.keymap.set("n", "K",  vim.lsp.buf.hover, {buffer = ev.buf, desc = "Hover the document and information"})
					-- 打开函数参数签名信息，了解函数需要传入哪些参数，以及每个参数类型和含义
					vim.keymap.set("n", "<leader>k", vim.lsp.buf.signature_help, {buffer = ev.buf, desc = "Signature help"})

					-- 查看当前位置可以执行的代码操作，比如修复错误，补充缺失内容，优化代码等
					vim.keymap.set({"n", "x"}, "<leader>ca", vim.lsp.buf.code_action, {buffer = ev.buf, desc = "code action"})
					-- 重命名变量
					vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, {buffer = ev.buf, desc = "rename variable"})

					-- 显示光标处的报错信息
					vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, {buffer = ev.buf, desc = "diagnostics info"})

					-- 将当前文档所有报错信息送入 location list，再用 :lopen 即可打开
					vim.keymap.set("n", "<leader>q", function()
														vim.diagnostic.setloclist()
														vim.cmd("lopen")
													end,
					{buffer = ev.buf, desc = "Open diagnostics list"})


					vim.keymap.set("n", "[d", function()
												vim.diagnostic.jump({ count = -1})
											  end, 
					{buffer = ev.buf, desc = "go to previous diagnostics"})

					vim.keymap.set("n", "]d", function()
												vim.diagnostic.jump({ count = 1})
											  end,  
					{buffer = ev.buf, desc = "go to next diagnostics"})
				end,
			})
			

		end,
	}
}
