" My latest vimrc.
" svnid: $Id: vimrc 2 2012-09-24 20:20:05Z wae $

:if &term == "xterm"
:  if has("terminfo")
:    set t_Co=16
:    set t_AB=[%?%p1%{8}%<%t%p1%{40}%+%e%p1%{92}%+%;%dm
:    set t_AF=[%?%p1%{8}%<%t%p1%{30}%+%e%p1%{82}%+%;%dm
:  else
:    set t_Co=8
:    set t_Sf=[3%dm
:    set t_Sb=[4%dm
:  endif
:endif
: set t_kb=

set textwidth=72
syntax enable
set number

set bg=dark

set backspace=eol,indent,start
set autoindent

" DWIM for case sensitivity
set ignorecase smartcase

" don't highlight the last search upon startup
set viminfo="h"

" Do C-style auto indentation on C/C++/Perl/Java/PHP
:filetype on
:autocmd FileType c,cpp,perl,java,php :set cindent
set expandtab
:autocmd FileType make :set noexpandtab

" stop Vim from beeping all the time
set vb

set statusline=%F%m%r%h%w\ type\ %Y\ POS=%l,%v\ [LEN=%L]
set laststatus=2

set tabstop=2
set shiftwidth=2
set softtabstop=2
set smarttab

set ruler

"Tell you if you are in insert mode
set showmode

"match parenthesis, i.e. ) with (  and } with {
set showmatch

"tell you how many lines have been changed
set report=0

"mice in my xterm? it's more likely than you think.
set mouse=a

au BufRead,BufNewFile *.perl set filetype=perl

set guioptions-=T
set guioptions-=m
" Windows only, obviously.
if has("win32")
  set guifont=Lucida_Console:h9
else
  set guifont=Nimbus\ Mono\ L\ 11
endif
