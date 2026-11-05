require("keymaps")
require("options")
require("lsp")

vim.pack.add({
	"https://github.com/Saghen/blink.cmp",
	"https://github.com/saghen/blink.lib",
	"https://github.com/nvim-treesitter/nvim-treesitter",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/nvim-mini/mini.pick",
	"https://github.com/christoomey/vim-tmux-navigator",
	"https://github.com/mattn/emmet-vim",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/stevearc/conform.nvim",
	"https://github.com/lukas-reineke/indent-blankline.nvim",
	"https://github.com/vague-theme/vague.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/nvim-mini/mini.surround",
	"https://github.com/lewis6991/gitsigns.nvim",
})

require("blink.cmp").setup({
	fuzzy = {
		implementation = "lua",
	},
	cmdline = {
		completion = { menu = { auto_show = true } },
	},
})
require("conform").setup({
	formatters_by_ft = {
		["_"] = { "trim_whitespace" },
		bash = { "shfmt" },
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

require("gitsigns").setup()

require("ibl").setup({
	indent = { char = "▏" },
})

require("oil").setup()
require("mini.pick").setup()
require("mini.surround").setup()
require("mason").setup()
require("mason-tool-installer").setup({
	ensure_installed = {
		"bash-language-server",
		"clangd",
		"clang-format",
		"css-lsp",
		"eslint-lsp",
		"gopls",
		"html-lsp",
		"json-lsp",
		"lua-language-server",
		"prettier",
		"pyright",
		"ruff",
		"shfmt",
		"stylua",
		"tailwindcss-language-server",
		"typescript-language-server",
		"yaml-language-server",
	},
})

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

require('vague').setup({
  transparent = true,
  bold = true,
  italic = false, -- Disable italic globally
  on_highlights = function(hl, colors) end,
  colors = {
    bg = '#141415',
  },
})


vim.diagnostic.config({
	virtual_text = true,
})

vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = function()
		vim.api.nvim_set_hl(0, "Pmenu", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "BlinkCmpMenu", { bg = "NONE" })
		vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder", { link = "FloatBorder" })
		vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { link = "CursorLine" })
	end,
})

vim.o.pumborder = "single"
vim.cmd("colorscheme vague")
vim.cmd(":hi statusline guibg=NONE")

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
