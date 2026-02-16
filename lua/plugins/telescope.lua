return {
	{
		"nvim-telescope/telescope.nvim",
		version = "*",
		dependencies = {
			"nvim-lua/plenary.nvim",
			{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- Windows: 需要有 make/gcc，没环境可先删掉这行
		},
		config = function()
			local telescope = require("telescope")
			local actions = require("telescope.actions")

			telescope.setup({
				defaults = {
					mappings = {
						i = {
							["<C-j>"] = actions.move_selection_next,
							["<C-k>"] = actions.move_selection_previous,
							["<Esc>"] = actions.close,
						},
					},
				},
			})

			-- 启用 fzf 扩展（如果装了）
			pcall(telescope.load_extension, "fzf")
		end,
		keys = {
			-- ✅ 常用：按 leader 后再按 f
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
			{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live grep" },
			{ "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
			{ "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help" },

			-- LSP 相关（你想要 gr 不开底部小窗，这几个很好用）
			{ "<leader>fd", "<cmd>Telescope lsp_definitions<cr>", desc = "LSP Definitions" },
			{ "<leader>fr", "<cmd>Telescope lsp_references<cr>", desc = "LSP References" },
			{ "<leader>fi", "<cmd>Telescope lsp_implementations<cr>", desc = "LSP Implementations" },
			{ "<leader>fs", "<cmd>Telescope lsp_document_symbols<cr>", desc = "Document Symbols" },
			{ "<leader>fS", "<cmd>Telescope lsp_workspace_symbols<cr>", desc = "Workspace Symbols" },

			-- 其他常用
			{ "<leader>fo", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
			{ "<leader>fk", "<cmd>Telescope keymaps<cr>", desc = "Keymaps" },
			{ "<leader>fc", "<cmd>Telescope commands<cr>", desc = "Commands" },
			{ "<leader>f/", "<cmd>Telescope current_buffer_fuzzy_find<cr>", desc = "Fuzzy in current buffer" },
		},
	},
}
