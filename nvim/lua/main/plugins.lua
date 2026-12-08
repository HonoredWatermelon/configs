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
	-- Dashboard
	{
		"goolord/alpha-nvim",
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")
			--Header
			local v = vim.version()
			local versionStr = string.format("%d.%d", v.major, v.minor)
			dashboard.section.header.val = { "Neovim " .. versionStr .. " ^_^" }
			-- Buttons
			dashboard.section.buttons.val = {
				dashboard.button("n", "📄 New File", ":enew<CR>"),
				dashboard.button("o", "📁 Open File", ":Telescope find_files<CR>"),
				dashboard.button("r", "🎬 Recents", ":Telescope oldfiles<CR>"),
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
	}
}
