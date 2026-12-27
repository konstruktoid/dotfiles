set encoding=utf-8
set fileencoding=utf-8
set maxmempattern=25000
set modeline
set nobackup
set noswapfile
set nowritebackup
set number
set relativenumber
set ruler
set viminfo=
syntax on

highlight ExtraWhitespace ctermbg=darkgreen guibg=lightgreen

match ExtraWhitespace /\s\+$/

set ai sw=2 ts=2 sta et fo=croql

function! s:SetMatches() abort
  call clearmatches()
  if &buftype !=# ''
    return
  endif
  call matchadd('Search', '\%<81v.\%>77v', -1)
  call matchadd('ErrorMsg', '\%>80v.\+', -1)
  match ExtraWhitespace /^\t*\zs \+/
endfunction

" A new terminal has no buftype until TermOpen.
au BufWinEnter,TermOpen * call s:SetMatches()

au BufWritePre * :%s/\s\+$//e

au FileType * setlocal ai sw=2 ts=2 sts=0 et fo=croql
au FileType go setlocal sw=8 ts=8 noet nolist
au FileType make setlocal noet
au FileType python setlocal sw=4 ts=4
au FileType rust setlocal sw=4 ts=4 nolist

au InsertEnter * match ExtraWhitespace /\s\+\%#\@<!$/
au InsertLeave * match ExtraWhitespace /\s\+$/
au InsertLeave * match ExtraWhitespace /^\t*\zs \+/

lua require('claudecode').setup({ terminal = { provider = 'native' } })

" ClaudeCodeAdd splits its argument on spaces, so call the plugin directly.
function! s:AddCurrentFile() abort
  let l:path = expand('%:p')
  if getftype(l:path) ==# ''
    echohl ErrorMsg | echomsg 'The current buffer is not a file on disk' | echohl None
    return
  endif
  call luaeval("require('claudecode').send_at_mention(_A)", l:path)
endfunction

nnoremap <leader>ac <cmd>ClaudeCode<cr>
tnoremap <leader>ac <cmd>ClaudeCode<cr>
nnoremap <leader>ab <cmd>call <SID>AddCurrentFile()<cr>
xnoremap <leader>as <cmd>ClaudeCodeSend<cr>
nnoremap <leader>aa <cmd>ClaudeCodeDiffAccept<cr>
nnoremap <leader>ad <cmd>ClaudeCodeDiffDeny<cr>
