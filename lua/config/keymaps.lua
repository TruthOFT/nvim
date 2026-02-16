vim.g.mapleader = " "
local keymap = vim.keymap

-- insert mode
keymap.set("i", "jk", "<ESC>", { desc = "Exit insert mode" })
keymap.set("i", "<C-z>", "<C-o>u", { noremap = true, silent = true })
-- visual mode
keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })
keymap.set("v", "<Tab>", ">gv", { noremap = true, silent = true })
keymap.set("v", "<S-Tab>", "<gv", { noremap = true, silent = true })

-- normal mode
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlight" })
keymap.set("n", "<C-s>", ":w<CR>", { desc = "Save file" })
keymap.set("n", "<C-z>", "u", { noremap = true, silent = true })

-- quit group
keymap.set("n", "<leader>qq", "<cmd>q<CR>", { desc = "Quit" })
keymap.set("n", "<leader>qa", "<cmd>qa<CR>", { desc = "Quit all" })
keymap.set("n", "<leader>qw", "<cmd>wq<CR>", { desc = "Write & quit" })
keymap.set("n", "<leader>qQ", "<cmd>q!<CR>", { desc = "Quit (force)" })
keymap.set("n", "<leader>qA", "<cmd>qa!<CR>", { desc = "Quit all (force)" })
