-- Prefix list
local builtin = require("telescope.builtin")

-- Shortcut
local mp = vim.keymap.set

-- Telescope
mp("n", "<leader>ff", builtin.find_files)
mp("n", "<leader>fg", builtin.live_grep)
mp("n", "<leader>fb", builtin.buffers)

-- Oil
mp("n", "<leader>ocd", "<CMD>Oil<CR>")
