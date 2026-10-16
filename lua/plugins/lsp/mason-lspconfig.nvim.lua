return {
	'mason-org/mason-lspconfig.nvim',
	version = '2.*',
	event = { 'BufReadPre', 'BufNewFile' },
	dependencies = {
		{
			'mason-org/mason.nvim',
			version = '2.*',
			cmd = { 'Mason', 'MasonInstall', 'MasonUpdate', 'MasonUninstall' },
			opts = {},
		},
		{
			'neovim/nvim-lspconfig',
			version = '2.*',
		},
	},
	opts = {
		automatic_enable = {
			exclude = {
				'harper_ls',
			},
		},
	},
}
