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

--
--
local cc_types = {
	"feat",
	"fix",
	"docs",
	"style",
	"refactor",
	"perf",
	"test",
	"build",
	"ci",
	"chore",
	"revert",
}

vim.api.nvim_create_autocmd("FileType", {
	pattern = "gitcommit",
	callback = function(ev)
		vim.keymap.set("n", "<leader>ct", function()
			vim.ui.select(cc_types, { prompt = "Conventional Commit type" }, function(choice)
				if not choice then
					return
				end

				-- 写到第一行：type: （如果已有内容就前置）
				local line = vim.api.nvim_buf_get_lines(ev.buf, 0, 1, false)[1] or ""
				if line == "" then
					vim.api.nvim_buf_set_lines(ev.buf, 0, 1, false, { choice .. ": " })
				else
					vim.api.nvim_buf_set_lines(ev.buf, 0, 1, false, { choice .. ": " .. line })
				end

				-- 光标去行尾开始输入
				vim.api.nvim_win_set_cursor(0, { 1, #vim.api.nvim_buf_get_lines(ev.buf, 0, 1, false)[1] })
				vim.cmd("startinsert!")
			end)
		end, { buffer = ev.buf, desc = "Pick conventional commit type" })
	end,
})
