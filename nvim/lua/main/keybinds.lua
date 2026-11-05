-- Leader key & shortcut
vim.g.mapleader = " "
local mp = vim.keymap.set

-- Clear search highlight
mp("n", "<leader>cl", ":nohlsearch<CR>")

-- Netrw
mp("n", "<leader>cd", ":Ex<CR>")
