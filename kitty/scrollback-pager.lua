-- Keeps the pane's size, so lines wrap where kitty wrapped them
vim.o.laststatus = 0
vim.o.cmdheight = 0
vim.o.showtabline = 0

vim.o.shadafile = "NONE"
vim.o.swapfile = false
vim.o.clipboard = "unnamedplus"
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.termguicolors = true
-- Lets kitty's background opacity show through
vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })

-- Escape codes print nothing, so a line of only codes counts as blank
local function visible(line)
	return (line:gsub("\27%[[0-?]*[ -/]*[@-~]", ""):gsub("\27%].-\27\\", ""):gsub("\27%].-\7", ""))
end

function ScrollbackPager(top_line, cursor_line, cursor_column)
	-- First, so an error below still leaves a way out
	vim.keymap.set("n", "q", "<Cmd>qa!<CR>")
	vim.keymap.set("n", "<Esc>", "<Cmd>qa!<CR>")

	local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
	-- kitty sends one line per screen row; the default 10000 can't hold its scrollback plus the screen
	vim.bo.scrollback = 100000
	vim.api.nvim_open_term(0, {})

	-- Async, and the line count can't tell: a new terminal already holds a screen of blank lines
	local last = #lines
	while last > 0 and visible(lines[last]) == "" do
		last = last - 1
	end
	vim.wait(2000, function()
		return last == 0 or vim.fn.getline(last) ~= ""
	end)

	-- 0 means no position, as for the last command's output
	if top_line < 1 then
		return
	end
	vim.api.nvim_win_set_cursor(0, { top_line, 0 })
	vim.cmd("normal! zt")
	if cursor_line >= 1 then
		vim.api.nvim_win_set_cursor(0, { top_line + cursor_line - 1, 0 })
		-- CURSOR_COLUMN counts cells, not bytes
		vim.cmd("normal! " .. cursor_column .. "|")
	end
end
