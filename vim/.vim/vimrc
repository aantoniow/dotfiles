"set the runtime path to include Vundle and initialize
set rtp+=~/.vim/bundle/Vundle.vim

" Add FZF to vim &runpath
set rtp+=/usr/local/opt/fzf

call vundle#begin()



Plugin 'VundleVim/Vundle.vim'
Plugin 'sbdchd/neoformat'
Plugin 'tpope/vim-vinegar'
Plugin 'vim-polyglot'
Plugin 'neoclide/coc.nvim'
Plugin 'honza/vim-snippets'
Plugin 'junegunn/fzf.vim'
Plugin 'tpope/vim-fugitive'
Plugin 'mhinz/vim-signify'
Plugin 'tpope/vim-surround'
Plugin 'puremourning/vimspector'
Plugin 'liuchengxu/vim-which-key'

call vundle#end()            " required

" My Configuration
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
set showcmd
set bg=light "Dark background
set path=.,**
set number
set hlsearch
set autoindent
set ignorecase
set updatetime=50
set hidden
colorscheme solarized

"experiment with possibly better performance
set ttyfast
set lazyredraw

"" rebind K to grep word under cursor useful without LSP
"nnoremap K :grep! "\b<C-R><C-W>\b"<CR>:cw<CR>

" bind ctrl_l to :noh
nnoremap <silent> <C-L> :nohlsearch<CR><C-L>

""TODO Testowe funkcje, na sprawdzenie właściciela commit'u-----------------
""whos line is that
"function! Whos() range
"    !git log -u -L 'a:firstline','a:lastline':%
"    "echo line('v')
"endfunction
"
""test function
"function! FirstAndLastLine() range
"    echo a:firstline, a:lastline
"endfunction

""FZF config------------------------------------------------------------------
""Map FZF to ctrlp
nmap <C-P> :FZF<CR>
let g:fzf_layout = { 'down': '20%' }


"" The Silver Searcher config ------------------------------------------------
if executable('ag')
  " Use ag over grep
  set grepprg=ag\ --java\ --ruby\ --python\ --nogroup\ --nocolor
endif



""Vim - snippets--------------------------------------------------------------
"" Use <C-l> for trigger snippet expand.
imap <C-l> <Plug>(coc-snippets-expand)

"" Use <C-j> for select text for visual placeholder of snippet.
vmap <C-j> <Plug>(coc-snippets-select)

"" Use <C-j> for jump to next placeholder, it's default of coc.nvim
let g:coc_snippet_next = '<c-j>'

"" Use <C-k> for jump to previous placeholder, it's default of coc.nvim
let g:coc_snippet_prev = '<c-k>'

"" Use <C-j> for both expand and jump (make expand higher priority.)
imap <C-j> <Plug>(coc-snippets-expand-jump)

"" Use <leader>x for convert visual selected code to snippet
xmap <leader>x  <Plug>(coc-convert-snippet)
""end of Vim -snippets


""----------------------------------------------------------------------
"" COC remapping
""
"" Use `[g` and `]g` to navigate diagnostics
"" Use `:CocDiagnostics` to get all diagnostics of current buffer in location list.
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)

"" GoTo code navigation.
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)

"" Use K to show documentation in preview window.
nnoremap <silent> K :call <SID>show_documentation()<CR>
""debuging
function! s:show_documentation()
  if (index(['vim','help'], &filetype) >= 0)
    execute 'h '.expand('<cword>')
  elseif (coc#rpc#ready())
    call CocActionAsync('doHover')
  else
    execute '!' . &keywordprg . " " . expand('<cword>')
  endif
endfunction

"" Add `:Format` command to format current buffer.
command! -nargs=0 Format :call CocAction('format')

"" Add `:Fold` command to fold current buffer.
command! -nargs=? Fold :call     CocAction('fold', <f-args>)

"" Add `:OR` command for organize imports of the current buffer.
command! -nargs=0 OR   :call     CocAction('runCommand', 'editor.action.organizeImport')

""----------------------------------------------------------------------------
" Vimspector Java debugger config
nmap <F1> :CocCommand java.debug.vimspector.start<CR>
let g:vimspector_enable_mappings = 'VISUAL_STUDIO'

""----------------------------------------------------------------------------
" Trying out which-key plugin
let mapleader=" "
nnoremap <Space> <Nop>
source ~/.vim/ftplugin/which-key.vim
set timeoutlen=500
