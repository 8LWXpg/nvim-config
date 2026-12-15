return {
	'nicolasgb/jj.nvim',
	version = '*',
	cmd = 'J',
	---@type jj.Config
	opts = {
		diff = { backend = 'codediff' },
	},
}
