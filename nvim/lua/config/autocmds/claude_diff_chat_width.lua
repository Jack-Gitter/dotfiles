local chat_width_percentage = 0.20

vim.api.nvim_create_autocmd('User', {
	desc = 'Shrink the Claude chat window while a diff is open and even out the diff panes',
	pattern = 'ClaudeCodeDiffOpened',
	callback = function(event)
		local chat_window = event.data.terminal_window
		if chat_window and vim.api.nvim_win_is_valid(chat_window) then
			local chat_width = math.floor(vim.o.columns * chat_width_percentage)
			vim.api.nvim_win_set_width(chat_window, chat_width)
			vim.cmd('wincmd =')
		end
	end,
})
