return
{
	-- Theme
	{
		"catppuccin/nvim",
		config = function()
			vim.cmd[[colorscheme catppuccin-mocha]]
			vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
		end,
	},

	-- Statusline
	{
		"nvim-lualine/lualine.nvim",
	},

	-- Fuzzy finder
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" }
	},

	-- Auto pairs
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true
	},

	-- Base16 themes
	{
		"rrethy/base16-nvim",
		priority = 1000,
		config = function()
			vim.cmd[[colorscheme base16-catppuccin-mocha]]
		end,
	},
}
