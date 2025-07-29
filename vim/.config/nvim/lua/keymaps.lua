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
-- vim.keymap.set('n', '<space>q', '<cmd>lua vim.lsp.buf.format()<CR>', opts)

vim.keymap.set('n', '<leader>q', '<cmd>lua vim.lsp.buf.format({async = true})<CR>')
vim.keymap.set('v', '<leader>q', '<cmd>lua vim.lsp.buf.format({async = true})<CR>')

vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
vim.keymap.set('n', '<space>dd', '<cmd>lua vim.diagnostic.setloclist()<CR>', opts)
vim.keymap.set('n', '<space>D', '<cmd>lua vim.diagnostic.setqflist()<CR>', opts)
vim.keymap.set('n', '[g', '<cmd>lua vim.diagnostic.goto_prev({ border = "rounded" })<CR>', opts)
vim.keymap.set('n', ']g', '<cmd>lua vim.diagnostic.goto_next({ border = "rounded" })<CR>', opts)
vim.keymap.set('n', '<space>ld', '<cmd>lua vim.lsp.diagnostic.set_loclist()<CR>', opts)
vim.keymap.set('n', '<space>a', '<cmd>lua vim.lsp.buf.code_action()<CR>', opts)
vim.keymap.set('v', '<space>a', '<cmd>lua vim.lsp.buf.code_action()<CR>', { noremap = true, silent = true })
vim.keymap.set('n', '<space>gm', ':Git mergetool<CR>', opts)
vim.keymap.set('n', '<space>gd', ':Gvdiffsplit!<CR>', opts)
vim.keymap.set('n', '<space>gl', ':Git log --oneline<CR>', opts)
vim.keymap.set('n', '<space>gg', ':Git<CR>', opts)

-- Debugging
 vim.keymap.set("n", "<leader>db", "<cmd>lua require'dap'.toggle_breakpoint()<cr>")
 vim.keymap.set("n", "<leader>dc", "<cmd>lua require'dap'.set_breakpoint(vim.fn.input('Breakpoint condition: '))<cr>")
 vim.keymap.set("n", "<leader>dL", "<cmd>lua require'dap'.set_breakpoint(nil, nil, vim.fn.input('Log point message: '))<cr>")
 vim.keymap.set("n", '<leader>dr', "<cmd>lua require'dap'.clear_breakpoints()<cr>")
 vim.keymap.set("n", '<leader>dl', '<cmd>Telescope dap list_breakpoints<cr>')
 vim.keymap.set("n", "<leader>dd", "<cmd>lua require'dap'.continue()<cr>")
 vim.keymap.set("n", "<leader>do", "<cmd>lua require'dap'.step_over()<cr>")
 vim.keymap.set("n", "<leader>di", "<cmd>lua require'dap'.step_into()<cr>")
 vim.keymap.set("n", "<leader>dO", "<cmd>lua require'dap'.step_out()<cr>")
 vim.keymap.set("n", '<leader>dD', function() require('dap').disconnect(); require('dapui').close(); end)
 vim.keymap.set("n", '<leader>dT', function() require('dap').terminate(); require('dapui').close(); end)
 vim.keymap.set("n", "<leader>dR", "<cmd>lua require'dap'.repl.toggle()<cr>")
 vim.keymap.set("n", "<leader>d;", "<cmd>lua require'dap'.run_last()<cr>")
 vim.keymap.set("n", '<leader>du', function() require "dap.ui.widgets".hover() end)
 vim.keymap.set("n", '<leader>d?', function() local widgets = require "dap.ui.widgets"; widgets.centered_float(widgets.scopes) end)
-- vim.keymap.set("n", '<leader>df', '<cmd>Telescope dap frames<cr>')
-- vim.keymap.set("n", '<leader>dh', '<cmd>Telescope dap commands<cr>')
-- vim.keymap.set("n", '<leader>de', function() require('telescope.builtin').diagnostics({default_text=":E:"}) end)
