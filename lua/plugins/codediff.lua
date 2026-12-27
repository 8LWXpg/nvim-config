return {
	'esmuellert/codediff.nvim',
	version = '*',
	cmd = 'CodeDiff',
	opts = {
		diff = {
			compact = true,
			layout = 'inline',
			ignore_trim_whitespace = true,
		},
		explorer = {
			width = 30,
			initial_focus = 'modified',
			focus_on_select = true,
			file_filter = { ignore = { '*.pdf', '*lock*', '*.png' } },
		},
	},
}
