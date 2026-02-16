return {
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		cmd = { "ToggleTerm", "TermExec" }, -- ✅ 只有用到命令时才加载
		keys = {
			{ "<leader>tn", "<cmd>ToggleTerm<cr>", desc = "Toggle terminal" },
			{ "<leader>tc", "<cmd>ToggleTermToggleAll<cr>", desc = "Toggle all terminals" }, -- 可选
			{ "<M-1>", "<cmd>ToggleTerm 1<cr>", desc = "Terminal 1" },
			{ "<M-2>", "<cmd>ToggleTerm 2<cr>", desc = "Terminal 2" },
			{ "<M-3>", "<cmd>ToggleTerm 3<cr>", desc = "Terminal 3" },
			{ "<M-4>", "<cmd>ToggleTerm 4<cr>", desc = "Terminal 4" },
			{ "<M-5>", "<cmd>ToggleTerm 5<cr>", desc = "Terminal 5" },
			{ "<M-6>", "<cmd>ToggleTerm 6<cr>", desc = "Terminal 6" },
			{ "<M-7>", "<cmd>ToggleTerm 7<cr>", desc = "Terminal 7" },
			{ "<M-8>", "<cmd>ToggleTerm 8<cr>", desc = "Terminal 8" },
			{ "<M-9>", "<cmd>ToggleTerm 9<cr>", desc = "Terminal 9" },
		},
		opts = function()
			local shell = (vim.fn.executable("pwsh") == 1) and "pwsh" or "powershell"
			return {
				shell = shell,
				direction = "horizontal",
				size = 15,
				start_in_insert = false,
				auto_scroll = false,
				shade_terminals = false,
				persist_size = true,

				-- ✅ 关键：别让 toggleterm 在插入/终端模式接管按键（减少输入开销）
				insert_mappings = false,
				terminal_mappings = false,
			}
		end,
		config = function(_, opts)
			require("toggleterm").setup(opts)
			-- 只在终端 buffer 里设置 Esc
			vim.api.nvim_create_autocmd("TermOpen", {
				callback = function(ev)
					vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { buffer = ev.buf, silent = true })
				end,
			})
		end,
	},
}
