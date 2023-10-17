vim.keymap.set('v', "<space>ca", "<ESC><CMD>lua vim.lsp.buf.range_code_action()<CR>",
{ noremap=true, silent=true, buffer=bufnr, desc = "Code actions" })

vim.keymap.set('v', "<space>em", [[<ESC><CMD>lua require('jdtls').extract_method(true)<CR>]],
{ noremap=true, silent=true, buffer=bufnr, desc = "Extract method" })

vim.keymap.set('v', "<space>ev", [[<ESC><CMD>lua require('jdtls').extract_variable(true)<CR>]],
{ noremap=true, silent=true, buffer=bufnr, desc = "Extract variable" })

vim.keymap.set('v', "<space>ec", [[<ESC><CMD>lua require('jdtls').extract_constant(true)<CR>]],
{ noremap=true, silent=true, buffer=bufnr, desc = "Extract constant" })

vim.keymap.set('v', "<space>ea", [[<ESC><CMD>lua require('jdtls').extract_variable_all(true)<CR>]],
{ noremap=true, silent=true, buffer=bufnr, desc = "Extract variable_all" })

vim.keymap.set('n', "<space>oi", [[<ESC><CMD>lua require('jdtls').organize_imports()<CR>]],

{ noremap=true, silent=true, buffer=bufnr, desc = "Extract method" })
vim.keymap.set('n', 'gD', '<Cmd>lua vim.lsp.buf.declaration()<CR>', opts)
vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<CR>', opts)
vim.keymap.set('n', '<space>D', '<cmd>lua vim.lsp.buf.type_definition()<CR>', opts)
vim.keymap.set('n', '<space>r', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
vim.keymap.set('n', '<space>q', '<cmd>lua vim.lsp.buf.format()<CR>', opts)
vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
vim.keymap.set('n', '<space>d', '<cmd>lua vim.lsp.diagnostic.show_line_diagnostics()<CR>', opts)
vim.keymap.set('n', '[g', '<cmd>lua vim.diagnostic.goto_prev({ border = "rounded" })<CR>', opts)
vim.keymap.set('n', ']g', '<cmd>lua vim.diagnostic.goto_next({ border = "rounded" })<CR>', opts)
vim.keymap.set('n', '<space>ld', '<cmd>lua vim.lsp.diagnostic.set_loclist()<CR>', opts)
vim.keymap.set('n', '<space>a', '<cmd>lua vim.lsp.buf.code_action()<CR>', opts)
