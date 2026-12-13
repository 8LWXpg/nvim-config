return {
	'esmuellert/codediff.nvim',
	version = '*',
	cmd = 'CodeDiff',
	opts = {
		diff = {
			layout = 'inline',
			ignore_trim_whitespace = true,
		},
		explorer = {
			width = 30,
			initial_focus = 'modified',
			file_filter = { ignore = { '*.pdf', '*lock*', '*.png' } },
		},
	},
}
