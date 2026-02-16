return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			vim.cmd([[colorscheme tokyonight]])
		end,
		opts = {},
	},

	{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },
	{
		"ellisonleao/gruvbox.nvim",
		priority = 1000,
		config = function()
			require("gruvbox").setup({
				contrast = "hard", -- "soft" | "medium" | "hard"
				transparent_mode = false,
			})
			vim.cmd.colorscheme("gruvbox")
		end,
	},
}
