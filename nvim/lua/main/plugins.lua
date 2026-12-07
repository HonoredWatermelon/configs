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
		"fionn/baseline",
	},
	-- Parser
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
		config = function()
			require("nvim-treesitter").setup({
				highlight = { enable = true },
				indent = { enable = true },
			})
		end,
	},
	-- Terminal
	{
		"akinsho/toggleterm.nvim",
		opts = { open_mapping = [[<c-\>]] }
	},
	-- Fuzzy finder
	{
		"nvim-telescope/telescope.nvim",
		dependencies = { "nvim-lua/plenary.nvim" }
	},
	-- File tree
	{
		"stevearc/oil.nvim",
		opts = {}
	},
	-- Commandline
	{
		"folke/noice.nvim",
		dependencies = { "MunifTanjim/nui.nvim" },
		opts = {
			messages = { enabled = false },
			popupmenu = { enabled = false },
			-- Commandline settings
			cmdline = {
				format = {
					cmdline = { icon = ">", title = " CMD " },
					search_down = { icon = "?" },
					search_up = { icon = "?" },
					lua = { icon = ">" },
				},
			},
			-- Size
			views = {
				cmdline_popup = { size = { min_width = 20 } }
			},
		},
	},
	-- Auto pairs
	{
		"windwp/nvim-autopairs",
		event = "InsertEnter",
		config = true
	},
}
