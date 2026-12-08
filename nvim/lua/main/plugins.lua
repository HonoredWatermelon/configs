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
		opts = { view_options = { show_hidden = true } }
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
					cmdline = { icon = "%", title = " CMD " },
					search_down = { icon = "?" },
					search_up = { icon = "?^" },
					help = { icon = "&" },
					lua = { icon = "@" },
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
	-- Dashboard
	{
		"goolord/alpha-nvim",
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")
			--Header
			local v = vim.version()
			local vStr = string.format("%d.%d", v.major, v.minor)
			dashboard.section.header.val = { "Neovim " .. vStr .. " :)" }
			-- Buttons
			dashboard.section.buttons.val = {
				dashboard.button("n", "📄 New", ":enew<CR>"),
				dashboard.button("f", "🔍 Find", ":Oil<CR>"),
				dashboard.button("q", "🚪 Quit", ":qa<CR>"),
			}
			alpha.setup(dashboard.opts)
		end,
	},
	-- Comments
	{
		"numtostr/comment.nvim", opts = {}
	},
	-- Animations
	{
		"josstei/whisk.nvim",
		init = function()
			vim.g.whisk_auto_setup = 0 end,
			opts = {},
		},
		-- Key handler
		{
			"folke/which-key.nvim",
			opts = {
				icons = {
					mappings = false,
					keys = {
						Up = "Up ",
						Down = "Down ",
						Left = "Left ",
						Right = "Right ",
						C = "C-",
						M = "M-",
						D = "D-",
						CR = "Enter ",
						Esc = "Esc ",
						Space = "Space ",
						Tab = "Tab ",
					},
				},
			},
		},
}
