require("blink.cmp").setup({
	fuzzy = {
		implementation = "lua",
	},
	completion = {
		menu = { border = "single", winblend = 0 },
		documentation = {
			window = { border = "single", winblend = 0 },
		},
	},
	signature = {
		window = { border = "single", winblend = 0 },
	},
	cmdline = {
		completion = { menu = { auto_show = true } },
	},
})
