-- Prefix list
local builtin = require("telescope.builtin")

-- Shortcut
local mp = vim.keymap.set

-- Telescope
mp("n", "<leader>fc", builtin.current_buffer_fuzzy_find, {desc = "Fuzzy FD"})
mp("n", "<leader>ff", builtin.find_files, {desc = "Find files"})
mp("n", "<leader>fg", builtin.live_grep, {desc = "Live grep"})
mp("n", "<leader>fo", builtin.oldfiles, {desc = "Old files"})
mp("n", "<leader>fb", builtin.buffers, {desc = "Find buffers"})
mp("n", "<leader>fk", builtin.keymaps, {desc = "Show keymaps"})

-- Oil
mp("n", "<leader>ocd", "<CMD>Oil<CR>", {desc = "Open oil"})
