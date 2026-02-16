return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		lazy = false,
		opts = {
			close_if_last_window = true,
			source_selector = {
				winbar = true, -- 放在 winbar 上（像标题/标签）
				statusline = false,
				sources = {
					{ source = "filesystem", display_name = "󰉓 Files" },
					{ source = "buffers", display_name = "󰈙 Buffers" },
					{ source = "git_status", display_name = "󰊢 Git" },
				},
			},
			-- 关键：浮动窗口 + 边框
			window = {
				position = "float",
				width = 40,
				popup_border_style = "rounded", -- "single" | "double" | "rounded" | "solid" | "shadow"
				-- 也可以用 window.popup_border_style = "single"
				mappings = {
					["<esc>"] = "close_window",
					["q"] = "close_window",
					["<tab>"] = "toggle_node",
					["<cr>"] = "open",
				},
			},

			filesystem = {
				follow_current_file = { enabled = true },
				hijack_netrw_behavior = "open_default",
				use_libuv_file_watcher = true,
			},

			default_component_configs = {
				indent = {
					with_markers = true,
					indent_marker = "│",
					last_indent_marker = "└",
					expander_collapsed = "",
					expander_expanded = "",
				},
				icon = { folder_closed = "", folder_open = "", default = "󰈙" },
				modified = { symbol = "●" },
				git_status = {
					symbols = {
						added = "✚",
						modified = "",
						deleted = "✖",
						renamed = "󰁕",
						untracked = "",
						ignored = "",
						unstaged = "󰄱",
						staged = "",
						conflict = "",
					},
				},
			},
		},

		-- 一些常用快捷键（可选）
		keys = {
			{ "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Neo-tree toggle" },
			{ "<leader>o", "<cmd>Neotree focus<cr>", desc = "Neo-tree focus" },
		},
	},
}
