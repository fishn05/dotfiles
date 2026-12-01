require("conform").setup({
	formatters_by_ft = {
		["_"] = { "trim_whitespace" },
		sh = { "shfmt" },
		c = { "clang-format" },
		css = { "prettier" },
		go = { "gofmt" },
		html = { "prettier" },
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		json = { "prettier" },
		lua = { "stylua" },
		python = { "ruff" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
		yaml = { "prettier" },
	},
})

