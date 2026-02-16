local cc_types = {
	"feat",
	"fix",
	"docs",
	"style",
	"refactor",
	"perf",
	"test",
	"build",
	"ci",
	"chore",
	"revert",
}

local function split_leading_emoji(line)
	line = line or ""
	local first, rest = line:match("^(%S+)%s+(.*)$")
	if not first then
		return nil, line
	end
	if first:match("^[%w_%-]") then
		return nil, line
	end
	return first, rest
end

local function apply_cc_type(bufnr, choice)
	local line = (vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1] or "")
	local emoji, rest = split_leading_emoji(line)

	local work = rest
	if work:match("^[%w%-]+%b()%s*:") or work:match("^[%w%-]+%s*:") then
		work = work:gsub("^[%w%-]+", choice, 1)
	elseif work == "" then
		work = choice .. ": "
	else
		work = choice .. ": " .. work
	end

	local new_line = emoji and (emoji .. " " .. work) or work
	vim.api.nvim_buf_set_lines(bufnr, 0, 1, false, { new_line })
	vim.api.nvim_win_set_cursor(0, { 1, #new_line })
	vim.cmd("startinsert!")
end

-- ✅ 从 telescope-gitmoji 的 entry 里稳妥提取 emoji 字符串（避免 entry.value 是 table）
local function pick_gitmoji_text(entry)
	if not entry then
		return ""
	end

	-- 最常见：entry.value 是 string 或 table
	local v = entry.value
	if type(v) == "string" then
		return v
	elseif type(v) == "table" then
		if type(v.emoji) == "string" then
			return v.emoji
		end
		if type(v.symbol) == "string" then
			return v.symbol
		end
		if type(v.gitmoji) == "string" then
			return v.gitmoji
		end
		if type(v.text) == "string" then
			return v.text
		end
		if type(v[1]) == "string" then
			return v[1]
		end
	end

	-- 有些实现把展示文本放在 ordinal/display：如 "✨ sparkles  Introduce new features."
	if type(entry.ordinal) == "string" then
		return entry.ordinal:match("^(%S+)") or entry.ordinal
	end
	if type(entry.display) == "string" then
		return entry.display:match("^(%S+)") or entry.display
	end

	return ""
end

local function apply_gitmoji(bufnr, emoji_choice)
	emoji_choice = tostring(emoji_choice or "")
	local line = (vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1] or "")
	local emoji, rest = split_leading_emoji(line)

	local new_line
	if emoji then
		new_line = emoji_choice .. " " .. rest
	else
		new_line = (line == "") and (emoji_choice .. " ") or (emoji_choice .. " " .. line)
	end

	vim.api.nvim_buf_set_lines(bufnr, 0, 1, false, { new_line })
	vim.api.nvim_win_set_cursor(0, { 1, #new_line })
	vim.cmd("startinsert!")
end

vim.api.nvim_create_autocmd("FileType", {
	pattern = { "gitcommit", "NeogitCommitMessage" }, -- ✅ 更稳：Neogit 有时用这个 filetype
	callback = function(ev)
		-- 可选：避免 <leader>g 被其它映射抢前缀
		vim.keymap.set("n", "<leader>g", "<Nop>", { buffer = ev.buf })

		vim.keymap.set({ "n", "i" }, "<leader>gt", function()
			vim.ui.select(cc_types, { prompt = "Conventional Commit type" }, function(choice)
				if not choice then
					return
				end
				apply_cc_type(ev.buf, choice)
			end)
		end, { buffer = ev.buf, desc = "Pick conventional commit type" })

		vim.keymap.set({ "n", "i" }, "<leader>ge", function()
			local ok, telescope = pcall(require, "telescope")
			if not ok then
				return
			end

			telescope.extensions.gitmoji.gitmoji({
				attach_mappings = function(prompt_bufnr, map)
					local actions = require("telescope.actions")
					local action_state = require("telescope.actions.state")

					map("i", "<CR>", function()
						local entry = action_state.get_selected_entry()
						actions.close(prompt_bufnr)

						local emoji_choice = pick_gitmoji_text(entry)
						if emoji_choice == "" then
							return
						end
						apply_gitmoji(ev.buf, emoji_choice)
					end)

					return true
				end,
			})
		end, { buffer = ev.buf, desc = "Gitmoji at line start" })
	end,
})
