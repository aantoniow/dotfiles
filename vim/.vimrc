"set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim
call vundle#begin()

" Add FZF to vim &runpath
set rtp+=/usr/local/opt/fzf

" - down / up / left / right
let g:fzf_layout = { 'down': '20%' }


Plugin 'VundleVim/Vundle.vim'
Plugin 'sbdchd/neoformat'
Plugin 'tpope/vim-vinegar'
Plugin 'vim-polyglot'
Plugin 'neoclide/coc.nvim'
Plugin 'honza/vim-snippets'
Plugin 'junegunn/fzf.vim'

call vundle#end()            " required

" My Configuration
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
let g:netrw_banner = 0
let g:netrw_liststyle = 3
let g:netrw_browse_split = 2
"let g:netrw_winsize = 25
set showcmd
set bg=light "Dark background
set path=.,**
set number
set hlsearch
set autoindent
set ignorecase
colorscheme solarized


" rebind K to grep word under cursor
"nnoremap K :grep! "\b<C-R><C-W>\b"<CR>:cw<CR>


"TODO Testowe funkcje, na sprawdzenie właściciela commit'u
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

"Map FZF to ctrlp
nmap <C-P> :FZF<CR>

" The Silver Searcher
if executable('ag')
  " Use ag over grep
  set grepprg=ag\ --java\ --ruby\ --python\ --nogroup\ --nocolor
endif



"Vim - snippets
"" Use <C-l> for trigger snippet expand.
imap <C-l> <Plug>(coc-snippets-expand)

" Use <C-j> for select text for visual placeholder of snippet.
vmap <C-j> <Plug>(coc-snippets-select)

" Use <C-j> for jump to next placeholder, it's default of coc.nvim
let g:coc_snippet_next = '<c-j>'

" Use <C-k> for jump to previous placeholder, it's default of coc.nvim
let g:coc_snippet_prev = '<c-k>'

" Use <C-j> for both expand and jump (make expand higher priority.)
imap <C-j> <Plug>(coc-snippets-expand-jump)

" Use <leader>x for convert visual selected code to snippet
xmap <leader>x  <Plug>(coc-convert-snippet)
"end of Vim -snippets




