" Run with: vim -Nu NONE -n -es -S test/selection.vim
set nocompatible
let s:root = fnamemodify(expand('<sfile>:p'), ':h:h')
execute 'set runtimepath^=' . fnameescape(s:root)
runtime plugin/expand_region.vim

function! s:select(text, column, keys) abort
  enew!
  call setline(1, a:text)
  call cursor(1, a:column)
  call feedkeys(a:keys . "\<Esc>", 'xt')
  let [start, end] = [getpos("'<")[2], getpos("'>")[2]]
  return strpart(a:text, start - 1, end - start + 1)
endfunction

let s:line = 'call winrestview(s:candidates[s:cur_index].prev_winview)'
call assert_equal(s:line[5:], s:select(s:line, 6, 'viw+'))
call assert_equal(s:line[5:], s:select(s:line, 6, 'v11l+'))
call assert_equal('winrestview', s:select(s:line, 6, '+'))
call assert_equal('winrestview', s:select(s:line, 6, '++_'))
call assert_equal(s:line, s:select(s:line, 1, 'v$+'))

if !empty(v:errors)
  for error in v:errors
    echomsg error
  endfor
  cquit
endif
qa!
