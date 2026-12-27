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

au BufWinEnter * let w:m1=matchadd('Search', '\%<81v.\%>77v', -1)
au BufWinEnter * let w:m2=matchadd('ErrorMsg', '\%>80v.\+', -1)
au BufWinEnter * match ExtraWhitespace /\s\+$/
au BufWinEnter * match ExtraWhitespace /^\t*\zs \+/

au BufWinLeave * call clearmatches()

au BufWritePost *.go !gofmt -w %
au BufWritePost *.md !mdl %
au BufWritePost *.pp !puppet-lint %
au BufWritePost *.py !black --check %
au BufWritePost *.py.j2 !black --check %
au BufWritePost *.py !ruff check --select ALL %
au BufWritePost *.py.j2 !ruff check --select ALL %
au BufWritePost *.py !codespell %
au BufWritePost *.sh !shellcheck -x --format gcc %
au BufWritePost *.sh.erb !shellcheck -x --format gcc %
au BufWritePost *.yaml !yamllint %
au BufWritePost *.yml !yamllint %
au BufWritePost Dockerfile* !hadolint %
au BufWritePost *.ts !deno --unstable lint %
au BufWritePost *.ts !deno fmt --check %

au BufWritePre * :%s/\s\+$//e

au FileType * setlocal ai sw=2 ts=2 sts=0 et fo=croql
au FileType go setlocal sw=8 ts=8 noet nolist
au FileType make setlocal noet
au FileType python setlocal sw=4 ts=4
au FileType rust setlocal sw=4 ts=4 nolist

au InsertEnter * match ExtraWhitespace /\s\+\%#\@<!$/
au InsertLeave * match ExtraWhitespace /\s\+$/
au InsertLeave * match ExtraWhitespace /^\t*\zs \+/
