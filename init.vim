lua require('config')

set tabstop=4
set shiftwidth=0
colorscheme sorbet
set number

if has("autocmd")
  au BufReadPost * if line("'\"") > 1 && line("'\"") <= line("$") | exe "normal! g'\"" | endif
endif
