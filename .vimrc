" Status bar
set laststatus=0

" Tab
set tabstop=4
set shiftwidth=4
set softtabstop=4
set autoindent

" Number
set number
set numberwidth=1
set cursorline
set cursorlineopt=line

" Tilde
set fillchars=eob:\ 
set shortmess=IfilnxtToOS

" Color
syntax off
hi Normal ctermbg=none ctermfg=none
hi LineNr ctermbg=none ctermfg=none
hi WildMenu ctermbg=none ctermfg=none
hi StatusLine ctermbg=none ctermfg=none

" Disable cache
set noswapfile
set viminfo=
