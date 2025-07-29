setlocal spell
setlocal wrap
setlocal linebreak
setlocal nolist
setlocal conceallevel=2
setlocal formatoptions+=t
setlocal spell
setlocal spelllang=pl


" Checkbox toggle
nnoremap <buffer> <leader>mc :call ToggleCheckbox()<CR>
function! ToggleCheckbox()
  let line = getline('.')
  if line =~ '^\s*-\s\[\s\]'
    call setline('.', substitute(line, '^\s*-\s\[\s\]\s*', '', ''))
  elseif line =~ '^\s*-\s\[x\]'
    call setline('.', substitute(line, '^\s*-\s\[x\]\s*', '- [ ] ', ''))
  else
    call setline('.', '- [ ] ' . line)
  endif
endfunction

" Checkbox check
nnoremap <buffer> <leader>mx :call CheckCheckbox()<CR>
function! CheckCheckbox()
  let line = getline('.')
  if line =~ '^\s*-\s\[\s\]'
    call setline('.', substitute(line, '^\s*-\s\[\s\]', '- [x]', ''))
  elseif line !~ '^\s*-\s\[x\]'
    call setline('.', '- [x] ' . line)
  endif
endfunction

" Wstaw link markdown
nnoremap <buffer> <leader>mu :call InsertMarkdownLink()<CR>
function! InsertMarkdownLink()
  let l:text = input('Tekst linku: ')
  let l:url = input('Adres URL: ')
  if l:text == '' || l:url == ''
    echo "Anulowano - podaj oba parametry"
    return
  endif
  let l:link = '[' . l:text . '](' . l:url . ')'
  execute "normal! a" . l:link
endfunction
