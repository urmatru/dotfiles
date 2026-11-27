syntax off
let g:loaded_matchparen = 1
set noshowmatch
set nonumber
set norelativenumber
set tabstop=4
set shiftwidth=4
set expandtab
set autoindent
set smartindent
set ignorecase
set smartcase
set incsearch
set hlsearch
set scrolloff=5
set wildmenu

nnoremap <A-#> :set number!<CR>
nnoremap <Esc># :set number!<CR>

highlight ModeMsg cterm=none gui=none

set noshowmode

set noshowmode
let &t_SI = "\e[6 q"
let &t_EI = "\e[4 q"

nnoremap <C-s> <C-u>



augroup FuncDefOnly
  autocmd!
  autocmd FileType c syntax off
  autocmd FileType c syntax match MyFuncDef /\<\h\w*\ze\s*(/ containedin=ALL
  autocmd FileType c syntax match MyNotFuncDef /;\s*$/
  autocmd FileType c syntax match MyFuncLine /^\s*[a-zA-Z_][a-zA-Z0-9_\s\*]*\<\h\w*\ze\s*(.\{-})\s*$/ contains=MyFuncDef
  autocmd FileType c syntax clear MyFuncDef
  autocmd FileType c syntax match MyFuncDef /\<\h\w*\ze\s*(/ contained
  autocmd FileType c highlight MyFuncDef ctermfg=Cyan cterm=bold guifg=Cyan gui=bold

set number

set noerrorbells
set visualbell
set t_vb=

set nohlsearch

nnoremap <Insert> i
inoremap <Insert> <Esc>
