return {
	'nicolasgb/jj.nvim',
	version = '*',
	cmd = 'J',
	opts = {
		diff = { backend = 'codediff' },
		cmd = { keymaps = {
			log = {
				select_next_revision = 'j',
				select_prev_revision = 'k',
			},
		} },
	},
}
