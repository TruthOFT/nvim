return {
	{
		"nvim-treesitter/nvim-treesitter",
		lazy = false,
		build = function()
			-- 确保 TSUpdate 运行前就指定编译器
			require("nvim-treesitter.install").compilers = { "gcc" }
			vim.cmd("TSUpdate")
		end,
		config = function()
			require("nvim-treesitter").setup({
				ensure_installed = {
					"vim",
					"lua",
					"c",
					"cpp",
					"javascript",
					"typescript",
					"tsx",
					"vue",
					"html",
					"css",
					"json",
				},

				highlight = { enable = true, additional_vim_regex_highlighting = { "vue" } },
				indent = { enable = true },
			})
		end,
	},

	{
		"HiPhish/rainbow-delimiters.nvim",
		event = "VeryLazy",
		config = function()
			-- 用默认配置就能上色；这行不是必须，但有时能避免配色没启用的情况
			vim.g.rainbow_delimiters = { strategy = { [""] = require("rainbow-delimiters").strategy["global"] } }
		end,
	},
}
