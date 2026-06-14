-- treesitter for code parsing
return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	dependencies = {
		"nvim-treesitter/nvim-treesitter-context",
	},
	lazy = false,
	build = ":TSUpdate",
	config = function()
		require("nvim-treesitter").setup({
			install_dir = vim.fn.stdpath("data") .. "/site",
		})
		require("nvim-treesitter").install({ "lua", "vim", "vimdoc", "python", "rust" })

		-- enable treesitter highlighting, skip for large files
		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				local buf = args.buf
				local max_filesize = 100 * 1024 -- 100 KB
				local ok, stats = pcall(vim.uv.fs_stat, vim.api.nvim_buf_get_name(buf))
				if ok and stats and stats.size > max_filesize then
					return
				end
				pcall(vim.treesitter.start, buf)
			end,
		})

		require("treesitter-context").setup({
			enable = true,
			max_lines = 5,
			min_window_height = 0,
			line_numbers = true,
			multiline_threshold = 20,
			trim_scope = "outer",
			mode = "cursor",
			separator = nil,
			zindex = 20,
		})
	end,
}
