return {
	{
		"nvim-tree/nvim-tree.lua",
		version = "*",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeFindFile" },
		keys = {
			{ "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "NvimTree Toggle" },
			{ "<leader>o", "<cmd>NvimTreeFocus<cr>", desc = "NvimTree Focus" },
			{ "<leader>f", "<cmd>NvimTreeFindFile<cr>", desc = "NvimTree Find File" },
		},
		opts = {
			-- 不用 netrw（建议关掉避免冲突）
			disable_netrw = true,
			hijack_netrw = true,

			-- 自动跟随当前文件（类似你 neo-tree 的 follow_current_file）
			update_focused_file = {
				enable = true,
				update_root = false,
			},

			-- 浮动窗口
			view = {
				float = {
					enable = true,
					open_win_config = function()
						local columns = vim.o.columns
						local lines = vim.o.lines
						local width = math.floor(columns * 0.55)
						local height = math.floor(lines * 0.65)

						return {
							border = "rounded",
							relative = "editor",
							row = math.floor((lines - height) / 2),
							col = math.floor((columns - width) / 2),
							width = width,
							height = height,
						}
					end,
				},
				width = 40, -- 有些版本仍会参考
			},

			-- 视觉/图标（可按需删）
			renderer = {
				indent_markers = { enable = true },
				icons = {
					show = {
						file = true,
						folder = true,
						folder_arrow = true,
						git = true,
					},
				},
			},

			-- 文件监视（类似 libuv watcher）
			filesystem_watchers = {
				enable = true,
			},

			-- 常用行为
			actions = {
				open_file = {
					quit_on_open = true, -- ✅ 打开文件后自动关闭树（你想要“回车后关掉”就开这个）
					resize_window = true,
				},
			},

			-- 过滤（可选）
			filters = {
				dotfiles = false,
			},
		},
		config = function(_, opts)
			require("nvim-tree").setup(opts)
		end,
	},
}
