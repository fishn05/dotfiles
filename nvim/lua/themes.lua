require("rose-pine").setup({
	variant = "moon",
	styles = {
		transparency = false,
	},
	palette = {
		moon = {
			base = "#101010", -- main background
		},
	},
})

local picker_bg = "#101010"

vim.api.nvim_create_autocmd("ColorScheme", {
	pattern = "*",
	callback = function()
		for _, group in ipairs({ "StatusLine", "StatusLineNC" }) do
			local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
			hl.bg = "#101010"
			hl.blend = 0
			vim.api.nvim_set_hl(0, group, hl)
		end
		for _, group in ipairs({
			"MiniPickNormal",
			"MiniPickBorder",
			"MiniPickBorderBusy",
			"MiniPickBorderText",
			"MiniPickPrompt",
			"MiniPickPromptCaret",
			"MiniPickPromptPrefix",
		}) do
			local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
			hl.bg = picker_bg
			hl.blend = 0
			vim.api.nvim_set_hl(0, group, hl)
		end
		vim.api.nvim_set_hl(0, "MiniPickBorder", {
			fg = require("rose-pine.palette").muted,
			bg = picker_bg,
			blend = 0,
		})
		for _, group in ipairs({
			"Pmenu",
			"BlinkCmpMenu",
			"BlinkCmpDoc",
			"BlinkCmpSignatureHelp",
		}) do
			local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
			hl.bg = picker_bg
			hl.blend = 0
			vim.api.nvim_set_hl(0, group, hl)
		end
		for _, group in ipairs({
			"BlinkCmpMenuBorder",
			"BlinkCmpDocBorder",
			"BlinkCmpDocSeparator",
			"BlinkCmpSignatureHelpBorder",
		}) do
			vim.api.nvim_set_hl(0, group, { link = "MiniPickBorder" })
		end
		vim.api.nvim_set_hl(0, "BlinkCmpMenuSelection", { link = "CursorLine" })
	end,
})

vim.o.pumborder = "single"
vim.cmd("colorscheme rose-pine")
