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

local function apply_gitmoji(bufnr, emoji_choice)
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
	pattern = "gitcommit",
	callback = function(ev)
		vim.keymap.set("n", "<leader>ct", function()
			vim.ui.select(cc_types, { prompt = "Conventional Commit type" }, function(choice)
				if not choice then
					return
				end
				apply_cc_type(ev.buf, choice)
			end)
		end, { buffer = ev.buf, desc = "Pick conventional commit type" })

		vim.keymap.set("n", "<leader>ge", function()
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

						local emoji_choice = entry.value or entry[1] or ""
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
