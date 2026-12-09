-- Disable built-in
vim.opt.showmode = false

-- Transparency
vim.api.nvim_set_hl(0, "StatusLine", {bg = "none"})

-- Color strip
local col = { fg = "cdd6f4", bg = "none" }

-- Theme table
local theme = {}

-- Write theme to table
for _, mode in ipairs({
	"normal",
	"insert",
	"visual",
	"replace",
	"command",
	"terminal"
}) do theme[mode] = {
	a = col, b = col, c = col,
	x = col, y = col, z = col
} end

-- Inactive section
theme.inactive = { a = col, b = col, c = col}

-- Begin
require("lualine").setup {
	options = {
		icons_enabled = false,
		theme = theme,
		component_separators = "";
		section_separators = "";
	},
	sections = {
		lualine_a = {"mode"},
		lualine_b = {},
		lualine_c = {},
		lualine_x = {},
		lualine_y = {"filename"},
		lualine_z = {"location"}
	},
}
