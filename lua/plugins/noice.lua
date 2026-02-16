-- lazy.nvim
return {
	"folke/noice.nvim",
	event = "VeryLazy",
	opts = {
		cmdline = { enabled = true },
		messages = { enabled = true },
		popupmenu = { enabled = true }, -- 命令行补全菜单
		lsp = {
			progress = { enabled = true },
			hover = { enabled = true },
			signature = { enabled = false },
		},
	},
	dependencies = {
		-- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
		"MunifTanjim/nui.nvim",
		-- OPTIONAL:
		--   `nvim-notify` is only needed, if you want to use the notification view.
		--   If not available, we use `mini` as the fallback
		"rcarriga/nvim-notify",
	},
}
