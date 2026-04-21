require'nvim-treesitter.configs'.setup {
	ensure_installed = { "c", "lua", "vim", "vimdoc", "query" , "markdown"},
	sync_install = true,
	auto_install = true,
	highlight = {
		enable = true,
		additional_vim_regex_highlighting = false,
	},
	indent = { enable = true },
	textobjects = {
		select = {
			enable = true,
			lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
			keymaps = {
				-- You can use the capture groups defined in textobjects.scm
				['aa'] = '@parameter.outer',
				['ia'] = '@parameter.inner',
				['am'] = '@function.outer',
				['im'] = '@function.inner',
				['ac'] = '@class.outer',
				['ic'] = '@class.inner',
				['ii'] = '@conditional.inner',
				['ai'] = '@conditional.outer',
				['il'] = '@loop.inner',
				['al'] = '@loop.outer',
				['at'] = '@comment.outer',
			},
		},
	}
}
