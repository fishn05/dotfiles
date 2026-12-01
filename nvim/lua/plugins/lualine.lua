local lsp_progress_messages = {}
local lsp_spinners = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }

vim.api.nvim_create_autocmd("LspProgress", {
	callback = function(event)
		local data = event.data
		local value = data.params.value
		if type(value) ~= "table" or not value.kind then
			return
		end

		local client_id = data.client_id
		local token = data.params.token
		lsp_progress_messages[client_id] = lsp_progress_messages[client_id] or {}
		local messages = lsp_progress_messages[client_id]
		if value.kind == "end" then
			messages[token] = nil
		else
			messages[token] = vim.tbl_extend("force", messages[token] or {}, value)
		end
	end,
})

local function lsp_progress()
	local status = {}
	for client_id, messages in pairs(lsp_progress_messages) do
		if not vim.lsp.get_client_by_id(client_id) then
			lsp_progress_messages[client_id] = nil
		else
			for _, msg in pairs(messages) do
				table.insert(status, (msg.percentage or 0) .. "%% " .. (msg.title or ""))
			end
		end
	end
	if #status == 0 then
		return ""
	end

	local ms = vim.uv.hrtime() / 1000000
	local frame = math.floor(ms / 120) % #lsp_spinners
	return table.concat(status, " | ") .. " " .. lsp_spinners[frame + 1]
end

local lualine_theme = require("lualine.themes.rose-pine")
for mode, sections in pairs(lualine_theme) do
	if mode ~= "inactive" then
		sections.a.fg = sections.a.bg
	end
	for _, section in pairs(sections) do
		section.bg = "#101010"
		section.blend = 0
	end
end

local function bracket_status(text)
	return text == "" and "" or ("[" .. text .. "]")
end

require("lualine").setup({
	options = {
		icons_enabled = true,
		theme = lualine_theme,
		disabled_filetypes = {
			statusline = {},
			winbar = {},
		},
		component_separators = { left = "|", right = "|" },
		section_separators = { left = "|", right = "|" },
		ignore_focus = {},
		always_divide_middle = true,
		always_show_tabline = true,
		globalstatus = false,
		refresh = {
			statusline = 120,
			tabline = 1000,
			winbar = 1000,
			refresh_time = 16, -- ~60fps
			events = {
				"WinEnter",
				"BufEnter",
				"BufWritePost",
				"SessionLoadPost",
				"FileChangedShellPost",
				"VimResized",
				"Filetype",
				"CursorMoved",
				"CursorMovedI",
				"ModeChanged",
			},
		},
	},
	sections = {
		lualine_a = { "mode" },
		lualine_b = { "branch", "diff", "diagnostics" },
		lualine_c = {
			{
				function()
					return vim.fn.fnamemodify(vim.fn.getcwd(), ":t")
				end,
				icon = "󰉋",
			},
			"filename",
		},
		lualine_x = {
			{ lsp_progress, fmt = bracket_status },
			{ "filetype", icons_enabled = false, fmt = bracket_status },
		},
		lualine_y = { "progress" },
		lualine_z = { "location", "fileformat" },
	},
	inactive_sections = {
		lualine_a = {},
		lualine_b = {},
		lualine_c = { "filename" },
		lualine_x = { "location" },
		lualine_y = {},
		lualine_z = {},
	},
	tabline = {},
	winbar = {},
	inactive_winbar = {},
	extensions = {},
})
