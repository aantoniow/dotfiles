"download vim-plug if needed
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()
    Plug 'neovim/nvim-lspconfig'
    Plug 'mfussenegger/nvim-jdtls'
    Plug 'hrsh7th/nvim-compe'
    Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate'}

    Plug 'junegunn/fzf.vim'
    Plug 'tpope/vim-fugitive'
    Plug 'mhinz/vim-signify'
    Plug 'tpope/vim-surround'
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
set noincsearch "turn off moving while typing in search

" bind ctrl_l to :noh (refresh)
noremap l <nop>
nnoremap <silent> <C-L> :nohlsearch<CR><C-L>

" rebind H to grep word under cursor useful without LSP
nnoremap h :grep! "\b<C-R><C-W>\b"<CR>:cw<CR>

"testing colorscheme
set t_Co=256

"compereq
set completeopt=menuone,noselect

"FZF config------------------------------------------------------------------
"Map FZF to ctrlp
nmap <C-P> :FZF<CR>
nmap l :Buffers<CR>
let g:fzf_layout = { 'down': '20%' }
"Im testing whether I can filter out '.class' files
let $FZF_DEFAULT_COMMAND = 'ag -g "\.yml|\.sh|\.java|\.xml|\.md|\.less|\.jsp|\.py|\.cpp|\.c|\.php|\.cs|\.h|\.pl|\.cgi|\.cfg|\.dll|\.rb"'

" The Silver Searcher config ------------------------------------------------
if executable('ag')
  " Use ag over grep
  set grepprg=ag\ --java\ --ruby\ --python\ --nogroup\ --nocolor
endif

"compe 
inoremap <silent><expr> <C-Space> compe#complete()
inoremap <silent><expr> <CR>      compe#confirm('<CR>')
inoremap <silent><expr> <C-e>     compe#close('<C-e>')
inoremap <silent><expr> <C-f>     compe#scroll({ 'delta': +4 })
inoremap <silent><expr> <C-d>     compe#scroll({ 'delta': -4 })

lua require('compe_config')

augroup jdtls_lsp
    autocmd!
    autocmd FileType java lua require'jdt_my_config'.setup()
augroup end

