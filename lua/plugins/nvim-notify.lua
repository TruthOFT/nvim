return {
	{
		"rcarriga/nvim-notify",
		event = "VeryLazy",
		config = function()
			local notify = require("notify")
			notify.setup({
				timeout = 2000,
				stages = "fade_in_slide_out",
				render = "default",
				max_width = 60,
				max_height = 10,
			})
			vim.notify = notify
		end,
	},
}
