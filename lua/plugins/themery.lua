return {
	{
		"zaldih/themery.nvim",
		lazy = false,
		config = function()
			require("themery").setup({
				themes = {
					-- Gruvbox
					{
						name = "Gruvbox Dark",
						colorscheme = "gruvbox",
						before = [[ vim.opt.background = "dark" ]],
					},
					{
						name = "Gruvbox Light",
						colorscheme = "gruvbox",
						before = [[ vim.opt.background = "light" ]],
					},

					-- Catppuccin
					{ name = "Catppuccin Latte", colorscheme = "catppuccin-latte" },
					{ name = "Catppuccin Frappe", colorscheme = "catppuccin-frappe" },
					{ name = "Catppuccin Macchiato", colorscheme = "catppuccin-macchiato" },
					{ name = "Catppuccin Mocha", colorscheme = "catppuccin-mocha" },

					-- Tokyonight
					{ name = "Tokyonight Day", colorscheme = "tokyonight-day" },
					{ name = "Tokyonight Storm", colorscheme = "tokyonight-storm" },
					{ name = "Tokyonight Moon", colorscheme = "tokyonight-moon" },
					{ name = "Tokyonight Night", colorscheme = "tokyonight-night" },
				},
				livePreview = true,
			})

			vim.keymap.set("n", "<leader>ut", "<cmd>Themery<cr>", { desc = "Theme picker" })
		end,
	},
}
