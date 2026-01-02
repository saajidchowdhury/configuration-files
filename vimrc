filetype plugin indent on
set tabstop=4
set shiftwidth=4
set expandtab
set number
syntax enable
inoremap <Esc> <Esc>:w<CR>
"set clipboard=unnamed
au BufNewFile *.tex 0r ~/.vim/temp.tex
au BufNewFile *.cpp 0r ~/.vim/temp.cpp
command G w | !g++ -std=c++23 %
command F w | !gfortran %
command J %y+
set hlsearch
