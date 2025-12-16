" ================= 由聊天记录恢复的 .vimrc =================

" Comments in Vimscript start with a "
set nocompatible
syntax on
set shortmess+=I
set number
set relativenumber
set laststatus=2
set backspace=indent,eol,start
set hidden
set ignorecase
set smartcase
set incsearch
nmap Q <Nop>
set noerrorbells visualbell t_vb=
set mouse+=a
set ruler
set softtabstop=2
set tabstop=2
set smartindent
set magic
set autoindent
set shiftwidth=2

" 禁用方向键
nnoremap <Left>  :echoe "Use h"<CR>
nnoremap <Right> :echoe "Use l"<CR>
nnoremap <Up>    :echoe "Use k"<CR>
nnoremap <Down>  :echoe "Use j"<CR>
inoremap <Left>  <ESC>:echoe "Use h"<CR>
inoremap <Right> <ESC>:echoe "Use l"<CR>
inoremap <Up>    <ESC>:echoe "Use k"<CR>
inoremap <Down>  <ESC>:echoe "Use j"<CR>

" ================= Embedded & Linux Dev Additions =================

filetype plugin indent on
set cursorline
set pastetoggle=<F2>

" 智能括号补全 (C/Cpp/Python)
func! AutoClose()
    inoremap <buffer> ( ()<Esc>i
    inoremap <buffer> { {}<Esc>i
    inoremap <buffer> [ []<Esc>i
    inoremap <buffer> " ""<Esc>i
    inoremap <buffer> ' ''<Esc>i
endfunc
autocmd FileType c,cpp,python call AutoClose()

" F5 一键运行
map <F5> :call CompileRunGcc()<CR>
func! CompileRunGcc()
  exec "w"
  if &filetype == 'c'
    exec "!gcc % -o %< && ./%<"
  elseif &filetype == 'cpp'
    exec "!g++ % -o %< && ./%<"
  elseif &filetype == 'sh'
    :!time bash %
  elseif &filetype == 'python'
    exec "!python3 %"
  endif
endfunc

" 修正版 Ctrl+z (变撤销)
nnoremap <C-z> u
inoremap <C-z> <C-o>u
nnoremap <C-y> <C-r>
inoremap <C-y> <C-o><C-r>

" 自动给 shell 脚本加执行权限
autocmd BufWritePost *.sh silent !chmod +x <afile>

" 代码片段缩写 (已修正版)
iabbrev bashhead #!/bin/bash<CR><CR>
iabbrev ifff if [  ]; then<CR>fi<Esc>k0f[llli
iabbrev cmain #include <stdio.h><CR><CR>int main(int argc, char *argv[]) {<CR><Space><Space>return 0;<CR>}<Esc>1kf{a<CR><Esc>kS
