return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,

	config = function(_, opts)
		-- 写死彩虹颜色（切主题也保持）
		local function set_snacks_indent_colors()
			local colors = {
				"#E06C75", -- red
				"#E5C07B", -- yellow
				"#61AFEF", -- blue
				"#D19A66", -- orange
				"#98C379", -- green
				"#C678DD", -- violet
				"#56B6C2", -- cyan
				"#ABB2BF", -- gray
			}

			for i, c in ipairs(colors) do
				vim.api.nvim_set_hl(0, ("SnacksIndent%d"):format(i), { fg = c })
				vim.api.nvim_set_hl(0, ("SnacksIndentScope%d"):format(i), { fg = c, bold = true })
			end
		end

		set_snacks_indent_colors()
		vim.api.nvim_create_autocmd("ColorScheme", {
			callback = set_snacks_indent_colors,
		})

		require("snacks").setup(opts)
	end,

	---@type snacks.Config
	opts = {
		bigfile = { enabled = true },

		dashboard = {
			enabled = true,
			header = [[
               ____ _                      
              / ___(_)_ __   __ _  ___ _ __
             | |  _| | '_ \ / _` |/ _ \ '__|
             | |_| | | | | | (_| |  __/ |   
              \____|_|_| |_|\__, |\___|_|   
                            |___/          
            ]],
		},

		-- ✅ 彩色缩进 + 彩色 scope
		indent = {
			enabled = true,
			char = "│",
			hl = {
				"SnacksIndent1",
				"SnacksIndent2",
				"SnacksIndent3",
				"SnacksIndent4",
				"SnacksIndent5",
				"SnacksIndent6",
				"SnacksIndent7",
				"SnacksIndent8",
			},
			scope = {
				enabled = true,
				char = "│",
				hl = {
					"SnacksIndentScope1",
					"SnacksIndentScope2",
					"SnacksIndentScope3",
					"SnacksIndentScope4",
					"SnacksIndentScope5",
					"SnacksIndentScope6",
					"SnacksIndentScope7",
					"SnacksIndentScope8",
				},
			},
		},

		input = { enabled = false },
		picker = { enabled = true },
		notifier = { enabled = false },
		quickfile = { enabled = true },

		-- scope 引擎（对 vue 这类注入更友好）
		scope = {
			enabled = false,
			treesitter = { injections = true },
		},

		scroll = { enabled = false },
		statuscolumn = { enabled = true },
		words = { enabled = false },
	},
}
