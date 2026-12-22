return {
	{
		'catppuccin/nvim',
		name = 'catppuccin',
		priority = 1000,
		opts = {
			flavour = 'mocha',
			transparent_background = true,
		},
		init = function() vim.cmd([[colorscheme catppuccin-mocha]]) end,
	},
	{
		enabled = false,
		'folke/tokyonight.nvim',
		lazy = false,
		priority = 1000,
		opts = {},
		init = function() vim.cmd([[colorscheme tokyonight-night]]) end,
	},
}
