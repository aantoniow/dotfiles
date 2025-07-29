"download vim-plug if needed
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif

call plug#begin()
    Plug 'mfussenegger/nvim-jdtls'
    Plug 'neovim/nvim-lspconfig'
    Plug 'nvim-treesitter/nvim-treesitter', {'do': ':TSUpdate all'}
    Plug 'nvim-treesitter/nvim-treesitter-textobjects'
    Plug 'junegunn/fzf.vim'
    Plug 'tpope/vim-fugitive'
    Plug 'mhinz/vim-signify'
    Plug 'tpope/vim-surround'
    Plug 'preservim/nerdtree'
    Plug 'easymotion/vim-easymotion'
    Plug 'hrsh7th/cmp-nvim-lsp'
    Plug 'hrsh7th/cmp-buffer'
    Plug 'hrsh7th/cmp-path'
    Plug 'hrsh7th/cmp-cmdline'
    Plug 'hrsh7th/nvim-cmp'
    Plug 'SirVer/ultisnips'
    Plug 'navarasu/onedark.nvim'
    Plug 'maxmx03/solarized.nvim'
    Plug 'TamaMcGlinn/quickfixdd'

    "dap plugin and some additional plugins
    Plug 'mfussenegger/nvim-dap'
    Plug 'rcarriga/nvim-dap-ui'
    Plug 'nvim-neotest/nvim-nio'

    Plug 'scottmckendry/cyberdream.nvim'
    "Plug 'echasnovski/mini.animate'

call plug#end()

source $HOME/.config/nvim/plug-config/auto-cmp.lua
"source $HOME/.config/nvim/lua/minianimations.lua
source $HOME/.config/nvim/lua/nvim-dap-ui.lua


" Add FZF to vim &runpath
set rtp+=/usr/local/opt/fzf

set packpath+=/Users/antek/.config/nvim
set packpath+=/Users/antek/.config/nvim/plugged
set packpath+=/Users/antek/.config/nvim/plug-config
set packpath+=/Users/antek/.config/nvim/lua
set runtimepath+=/Users/antek/.config/nvim
set runtimepath+=/Users/antek/.config/nvim/colors
set runtimepath+=/Users/antek/.config/nvim/plugged
set runtimepath+=/Users/antek/.config/nvim/plug-config
set runtimepath+=/Users/antek/.config/nvim/lua/keymaps.lua
set runtimepath+=/Users/antek/.config/nvim/lua/solarized.lua
set runtimepath+=/Users/antek/.config/nvim/lua

lua require('treesitter_config')
lua require('templates')
" lua require('mini.animate')

syntax enable
let g:editorconfig = v:true
set bs=2
set clipboard=unnamed
"set tabstop=8 "tab width
"set softtabstop=4 "tab width
"set shiftwidth=4
"set expandtab "Spaces instead tabs
set enc=utf-8
set fileencoding=utf-8
filetype plugin on
filetype plugin indent on
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 2
set path=.,**
set number
set relativenumber
set hlsearch
set autoindent
set ignorecase
set updatetime=200
set hidden
"set t_Co=256
"let g:solarized_termcolors=256
"autocmd VimEnter * colorscheme desert
"theme solarized/desert -- george
"colorscheme desert
"colorscheme monokai
colorscheme cyberdream
source $HOME/.config/nvim/plug-config/cyberdream.lua
set bg=light
set scrolloff=10 "offset after jump (high=middle screen)

"folding
"set foldmethod=expr
"set foldexpr=nvim_treesitter#foldexpr()

set nofixendofline

"experiment with possibly better performance
set lazyredraw
set nowrap "turn off word wrapping
"set noincsearch "turn off moving while typing in search

set wildignore+=*.class,*/target/*,*/node_modules/*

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

nnoremap H gT
nnoremap L gt

" rebind H to grep word under cursor useful without LSP
nnoremap <C-H> :silent grep! "\b<C-R><C-W>\b"<CR>:cw<CR>:redr!<CR>

" bind ctrl_l to :noh (refresh)
nnoremap <silent> <C-L> :nohlsearch<CR><C-L>
" bind ctrl_k to :Lines (search through buffers)
nnoremap <silent> <C-K> :Lines<CR><C-K>
" bind ctrl_j to :BLines (search through current buffer)
nnoremap <silent> <C-J> :BLines<CR><C-J>

"FZF config------------------------------------------------------------------
"Map FZF to ctrl_p
nmap <C-F> :FZF<CR>
nmap <C-G> :Git<CR>
nmap <C-S> :Buffers<CR>
let g:fzf_layout = { 'window': { 'width': 0.9, 'height': 0.7, 'relative': v:true }}
let g:fzf_preview_window = []

"testing : to ;
" nmap ; :
"Im testing whether I can filter out '.class' files
let $FZF_DEFAULT_COMMAND = 'ag --ignore target -g "\.yaml|\.sh|\.java|\.xml|\.md|\.less|\.py|\.cpp|\.c|\.php|\.cs|\.h|\.pl|\.cgi|\.cfg|\.dll|\.rb|\.properties|\.sql"'

" The Silver Searcher config ------------------------------------------------
if executable('ag')
  " Use ag over grep
  set grepprg=ag\ --silent\ --vimgrep\ $*
  set grepformat=%f:%l:%c:%m
endif

"map <Leader> <Plug>(easymotion-prefix)NERDTree config ------------------------------------------------------------
let  mapleader=' '
nnoremap <Leader>e :NERDTreeToggle<CR>
nnoremap <Leader>f :NERDTreeFind<CR>

"easymotion test configuration
" <Leader>f{char} to move to {char}
map  <Leader><Leader>f <Plug>(easymotion-bd-f)
nmap <Leader><Leader>f <Plug>(easymotion-overwin-f)

" s{char}{char} to move to {char}{char}
nmap <Leader><Leader>s <Plug>(easymotion-overwin-f2)

" Move to line
map <Leader><Leader>l <Plug>(easymotion-bd-jk)
nmap <Leader><Leader>l <Plug>(easymotion-overwin-line)

"set shell aliases to work within cmp prompt
set shellcmdflag=-ic

" setup fugitive git blame on a key
nnoremap gb :G blame<CR>

" Lower level ONLY FOR DEBUGGING!
lua vim.lsp.set_log_level("ERROR")

