return {
	{
		"olacin/telescope-gitmoji.nvim",
		dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim" },
		config = function()
			require("telescope").load_extension("gitmoji")
			vim.keymap.set("n", "<leader>gm", "<cmd>Telescope gitmoji<cr>", { desc = "Gitmoji" })
		end,
	},
}
