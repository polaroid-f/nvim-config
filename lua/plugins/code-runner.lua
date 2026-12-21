--1. <leader>rr run code_runner
--2. <leader>rf run file
--3. <leader>rc, close runner
--4. <leader>rp, run project
return{
	{
		"CRAG666/code_runner.nvim",
		cmd = {
			"Runcode", "RunFile", "RunProject", "RunClose", "CRFiletype", "CRProjects",
		},

		keys = {
			{ "<leader>rr", "<cmd>RunCode<CR>", desc = "Run Code" },
			{ "<leader>rf", "<cmd>RunFile<CR>", desc = "Run File" },
			{ "<leader>rc", "<cmd>RunClose<CR>", desc = "Close Runner" },
			{ "<leader>rp", "<cmd>RunProject<CR>", desc = "Run Project" },
		},

		config = function()
			require("code_runner").setup({
				mode = "term",
				focus = true,
				startinsert = true,

				term = {
					position = "bot",
					size = 10,
				},

				filetype = {
					python = 'python -u "$file"',
					java = {
						"cd $dir &&",
						"javac $fileName &&",
						"java $fileNameWithoutExt"
					},
					c = {
						'cd "$dir";',
						'gcc "$fileName" -o "$fileNameWithoutExt.exe";',
						'if ($LASTEXITCODE -eq 0) {',
						'& ".$fileNameWithoutExt.exe"',
						'}',
					},
					cpp = {
						'cd "$dir";',
						'g++ "$fileName" -o "$fileNameWithoutExt.exe";',
						'if ($LASTEXITCODE -eq 0) {',
						'& ".\\$fileNameWithoutExt.exe"',
						'}',
					},

				},
			})

		end,
	}
}
