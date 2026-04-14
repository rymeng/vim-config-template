" Set cache options
if !isdirectory(expand('~/.cache/vim'))
  call mkdir(expand('~/.cache/vim'), 'p')
endif
set viminfo+=n~/.cache/vim/.viminfo
let g:netrw_home = expand('~/.cache/vim')

" Set window options
set number

" Set syntax options
syntax on

" Set file type detection options
filetype on
autocmd BufNewFile,BufRead *.h set filetype=c

" Set automatic symbol completion
inoremap ' ''<esc>i
inoremap " ""<esc>i
inoremap ( ()<esc>i
inoremap [ []<esc>i

" C
autocmd FileType c set cindent tabstop=8 softtabstop=8 shiftwidth=8 noexpandtab
autocmd FileType c inoremap { {<cr>}<esc>O
autocmd FileType c set list listchars=tab:<->,trail:~

" Makefile
autocmd FileType make set smartindent tabstop=4 softtabstop=4 shiftwidth=4 noexpandtab
autocmd FileType make set list listchars=tab:<->,trail:~
