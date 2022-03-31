"download vim-plug if needed
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()
    "Plug 'mfussenegger/nvim-jdtls'
    Plug 'neovim/nvim-lspconfig'
    Plug 'kabouzeid/nvim-lspinstall'
    Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

    Plug 'junegunn/fzf.vim'
    Plug 'tpope/vim-fugitive'
    Plug 'mhinz/vim-signify'
    Plug 'tpope/vim-surround'
    Plug 'preservim/nerdtree'
call plug#end()

" Add FZF to vim &runpath
set rtp+=/usr/local/opt/fzf

set packpath+=~/.config/nvim
set packpath+=~/.config/nvim/plugged
set packpath+=~/.config/nvim/lua
set runtimepath+=~/.config/nvim
set runtimepath+=~/.config/nvim/colors
set runtimepath+=~/.config/nvim/plugged
set runtimepath+=~/.config/nvim/lua

lua require('treesitter_config')

syntax enable
set bs=2
set clipboard=unnamed
set tabstop=8 "tab width
set softtabstop=4 "tab width
set shiftwidth=4
set expandtab "Spaces instead tabs
set enc=utf-8
set fileencoding=utf-8
filetype plugin on
filetype plugin indent on
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 2
set bg=light "Dark background
set path=.,**
set number
set hlsearch
set autoindent
set ignorecase
set updatetime=200
set hidden
"autocmd VimEnter * colorscheme solarized
colorscheme solarized
set scrolloff=5 "offset after jump (high=middle screen)

"experiment with possibly better performance
set lazyredraw
set wrap! "turn off word wrapping
"set noincsearch "turn off moving while typing in search

" bind ctrl_l to :noh (refresh)
noremap l <nop>
nnoremap <silent> <C-L> :nohlsearch<CR><C-L>

"godsend mappings :d
"mappings for selection and then after indent > or <, it keeps selection 
vmap > >gv
vmap < <gv

"qq to start recording, big Q to instantly play that recording (and it kills
":Ex mode
nnoremap Q @q

"cnext cprev cfirst clast
nnoremap ]q :cnext<cr>
nnoremap [q :cprev<cr>
nnoremap ]Q :clast<cr>
nnoremap [Q :cfirst<cr>
" rebind H to grep word under cursor useful without LSP
nnoremap h :grep! "\b<C-R><C-W>\b"<CR>:cw<CR>

"testing colorscheme
set t_Co=256


"FZF config------------------------------------------------------------------
"Map FZF to ctrlp
nmap <C-P> :FZF<CR>
nmap l :Buffers<CR>
let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.5}}
"Im testing whether I can filter out '.class' files
let $FZF_DEFAULT_COMMAND = 'ag -g "\.yml|\.sh|\.java|\.xml|\.md|\.less|\.jsp|\.py|\.cpp|\.c|\.php|\.cs|\.h|\.pl|\.cgi|\.cfg|\.dll|\.rb"'

" The Silver Searcher config ------------------------------------------------
if executable('ag')
  " Use ag over grep
  set grepprg=ag\ --java\ --ruby\ --python\ --nogroup\ --nocolor
endif

"NERDTree config ------------------------------------------------------------
nnoremap <Space>e :NERDTreeToggle<CR>
nnoremap <Space>f :NERDTreeFind<CR>

"nvim-jdtls required !!!!!!!!!
"augroup jdtls_lsp
"    autocmd!
"    autocmd FileType java lua require'jdt_my_config'.setup()
"augroup end

"nvim-cmp
set completeopt=menu,menuone,noselect


"working java lsp :D
lua << EOF
-- keymaps
local on_attach = function(client, bufnr)
  local function buf_set_keymap(...) vim.api.nvim_buf_set_keymap(bufnr, ...) end
  local function buf_set_option(...) vim.api.nvim_buf_set_option(bufnr, ...) end

  buf_set_option('omnifunc', 'v:lua.vim.lsp.omnifunc')

  -- Mappings.
  local opts = { noremap=true, silent=true }
  buf_set_keymap('n', 'gD', '<Cmd>lua vim.lsp.buf.declaration()<CR>', opts)
  buf_set_keymap('n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>', opts)
  buf_set_keymap('n', 'K', '<Cmd>lua vim.lsp.buf.hover()<CR>', opts)
  buf_set_keymap('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<CR>', opts)
  buf_set_keymap('n', '<C-k>', '<cmd>lua vim.lsp.buf.signature_help()<CR>', opts)
  buf_set_keymap('n', '<space>wa', '<cmd>lua vim.lsp.buf.add_workspace_folder()<CR>', opts)
  buf_set_keymap('n', '<space>wr', '<cmd>lua vim.lsp.buf.remove_workspace_folder()<CR>', opts)
  buf_set_keymap('n', '<space>wl', '<cmd>lua print(vim.inspect(vim.lsp.buf.list_workspace_folders()))<CR>', opts)
  buf_set_keymap('n', '<space>D', '<cmd>lua vim.lsp.buf.type_definition()<CR>', opts)
  buf_set_keymap('n', '<space>r', '<cmd>lua vim.lsp.buf.rename()<CR>', opts)
  buf_set_keymap('n', 'gr', '<cmd>lua vim.lsp.buf.references()<CR>', opts)
  buf_set_keymap('n', '<space>d', '<cmd>lua vim.lsp.diagnostic.show_line_diagnostics()<CR>', opts)
  buf_set_keymap('n', '[g', '<cmd>lua vim.lsp.diagnostic.goto_prev()<CR>', opts)
  buf_set_keymap('n', ']g', '<cmd>lua vim.lsp.diagnostic.goto_next()<CR>', opts)
  buf_set_keymap('n', '<space>ld', '<cmd>lua vim.lsp.diagnostic.set_loclist()<CR>', opts)
  buf_set_keymap('n', '<space>a', '<cmd>lua vim.lsp.buf.code_action()<CR>', opts)


  -- Set some keybinds conditional on server capabilities
  if client.resolved_capabilities.document_formatting then
    buf_set_keymap("n", "C-f", "<cmd>lua vim.lsp.buf.formatting()<CR>", opts)
  elseif client.resolved_capabilities.document_range_formatting then
    buf_set_keymap("n", "C-f", "<cmd>lua vim.lsp.buf.range_formatting()<CR>", opts)
  end

  -- Set autocommands conditional on server_capabilities
  if client.resolved_capabilities.document_highlight then
    vim.api.nvim_exec([[
    augroup lsp_document_highlight
    autocmd! * <buffer>
    autocmd CursorHold <buffer> lua vim.lsp.buf.document_highlight()
    autocmd CursorMoved <buffer> lua vim.lsp.buf.clear_references()
    augroup END
    ]], false)
  end
end

-- config that activates keymaps and enables snippet support
local function make_config()
  local capabilities = vim.lsp.protocol.make_client_capabilities()
  capabilities.textDocument.completion.completionItem.snippetSupport = true
  return {
    -- enable snippet support
    capabilities = capabilities,
    -- map buffer local keybindings when the language server attaches
    on_attach = on_attach,
  }
end

-- lsp-install
local function setup_servers()
  require'lspinstall'.setup()

  -- get all installed servers
  local servers = require'lspinstall'.installed_servers()
  -- ... and add manually installed servers

  for _, server in pairs(servers) do
    local config = make_config()

    require'lspconfig'[server].setup(config)
  end
end

setup_servers()

-- Automatically reload after `:LspInstall <server>` so we don't have to restart neovim
require'lspinstall'.post_install_hook = function ()
  setup_servers() -- reload installed servers
  vim.cmd("bufdo e") -- this triggers the FileType autocmd that starts the server
end



EOF
