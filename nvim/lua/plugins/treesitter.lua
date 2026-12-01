require("nvim-treesitter").install({
	"bash",
	"dockerfile",
	"go",
	"html",
	"javascript",
	"json",
	"lua",
	"markdown",
	"toml",
	"tsx",
	"typescript",
	"yaml",
})

vim.api.nvim_create_autocmd("FileType", {
	pattern = {
		"bash",
		"dockerfile",
		"go",
		"html",
		"javascript",
		"javascriptreact",
		"json",
		"lua",
		"toml",
		"typescript",
		"typescriptreact",
		"yaml",
	},
	callback = function()
		vim.treesitter.start()
	end,
})
