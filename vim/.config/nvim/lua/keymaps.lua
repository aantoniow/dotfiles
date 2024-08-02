vim.keymap.set('v', "<space>em", "[[<ESC><CMD>lua require('jdtls').extract_method()<CR>]]",opts)

vim.keymap.set('v', "<space>ev", "[[<ESC><CMD>lua require('jdtls').extract_variable(true)<CR>]]",
{ noremap=true, silent=true, buffer=bufnr, desc = "Extract variable" })

vim.keymap.set('v', "<space>ec", "[[<ESC><CMD>lua require('jdtls').extract_constant(true)<CR>]]",
{ noremap=true, silent=true, buffer=bufnr, desc = "Extract constant" })

vim.keymap.set('v', "<space>ea", "[[<ESC><CMD>lua require('jdtls').extract_variable_all(true)<CR>]]",
{ noremap=true, silent=true, buffer=bufnr, desc = "Extract variable_all" })

vim.keymap.set('n', "<space>oi", "[[<ESC><CMD>lua require('jdtls').organize_imports()<CR>]]",
{ noremap=true, silent=true, buffer=bufnr, desc = "Organize imports" })

vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
--vim.keymap.set('n', '<space>D', '<cmd>lua vim.lsp.buf.type_definition()<CR>', opts)
vim.keymap.set('n', '<space>r', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
vim.keymap.set('n', '<space>q', '<cmd>lua vim.lsp.buf.format()<CR>', opts)
vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
vim.keymap.set('n', '<space>d', '<cmd>lua vim.diagnostic.setloclist()<CR>', opts)
vim.keymap.set('n', '<space>D', '<cmd>lua vim.diagnostic.setqflist()<CR>', opts)
vim.keymap.set('n', '[g', '<cmd>lua vim.diagnostic.goto_prev({ border = "rounded" })<CR>', opts)
vim.keymap.set('n', ']g', '<cmd>lua vim.diagnostic.goto_next({ border = "rounded" })<CR>', opts)
vim.keymap.set('n', '<space>ld', '<cmd>lua vim.lsp.diagnostic.set_loclist()<CR>', opts)
vim.keymap.set('n', '<space>a', '<cmd>lua vim.lsp.buf.code_action()<CR>', opts)
vim.keymap.set('n', '<space>gm', ':Git mergetool<CR>', opts)
vim.keymap.set('n', '<space>gd', ':Gvdiffsplit!<CR>', opts)
vim.keymap.set('n', '<space>gl', ':Git log --oneline<CR>', opts)
vim.keymap.set('n', '<space>gg', ':Git<CR>', opts)
