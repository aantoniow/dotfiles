"set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

Plugin 'VundleVim/Vundle.vim'
Plugin 'neoclide/coc.nvim'
Plugin 'sbdchd/neoformat'
Plugin 'kien/ctrlp.vim'
Plugin 'tpope/vim-vinegar'
Plugin 'vim-polyglot'
Plugin 'honza/vim-snippets'

call vundle#end()            " required
" To ignore plugin indent changes, instead use:
"filetype plugin on
"
" Brief help
" :PluginList       - lists configured plugins
" :PluginInstall    - installs plugins; append `!` to update or just
":PluginUpdate
" :PluginSearch foo - searches for foo; append `!` to refresh local cache
" :PluginClean      - confirms removal of unused plugins; append `!` to
"auto-approve removal
"
" see :h vundle for more details or wiki for FAQ
" Put your non-Plugin stuff after this line







syntax enable
set bs=2
set pastetoggle=<F2>   " don't know what is that for
set clipboard=unnamed
augroup BgHighlight
  autocmd!
  autocmd WinLeave * set nocul
augroup END
nnoremap <buffer> <F9> :exec '!python' shellescape(@%, 1)<cr>
set t_Co=256   " This is may or may not needed in iTerm2
set tabstop=8 "tab width
set softtabstop=4 "tab width
set shiftwidth=4
set expandtab "Spaces instead tabs
set enc=utf-8
set fileencoding=utf-8
filetype plugin on
filetype plugin indent on
let g:netrw_liststyle = 3
let g:netrw_banner = 0
let g:netrw_browse_split = 2
let g:netrw_winsize = 25
set showcmd
set bg=light "Dark background
set path=.,**
set number
set hlsearch
set autoindent
colorscheme solarized

"fix delete key
":fixdel

"remap K
" bind K to grep word under cursor
nnoremap K :grep! "\b<C-R><C-W>\b"<CR>:cw<CR>

"whos line is that
"function! Whos() range
"    !git log -u -L 'a:firstline','a:lastline':%
"    "echo line('v')
"endfunction
"
""test function
"function! FirstAndLastLine() range
"    echo a:firstline, a:lastline
"endfunction

" The Silver Searcher
if executable('ag')
  " Use ag over grep
  set grepprg=ag\ --java\ --ruby\ --python\ --nogroup\ --nocolor

  " Use ag in CtrlP for listing files. Lightning fast and respects .gitignore
  let g:ctrlp_user_command = 'ag %s -l --nocolor -g ""'

  " ag is fast enough that CtrlP doesn't need to cache
  let g:ctrlp_use_caching = 0
endif
