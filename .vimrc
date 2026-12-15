" Путь к лог-файлу (меняй здесь при необходимости)
let g:log_file = 'valgrind.log'
let s:log_origin_tab = 0

syntax off
let g:loaded_matchparen = 1
set noshowmatch
set noswapfile
set hidden

set number
set norelativenumber
hi LineNr ctermfg=178 guifg=#C4A000

set tabstop=4
set shiftwidth=4
set expandtab
set autoindent
set smartindent

set ignorecase
set smartcase
set incsearch
set nohlsearch
set scrolloff=5
set wildmenu

set noerrorbells
set visualbell
set t_vb=
set noshowmode
highlight ModeMsg cterm=none gui=none
set clipboard=unnamedplus

let &t_SI = "\e[6 q"
let &t_EI = "\e[4 q"

nnoremap <A-#> :set number!<CR>
nnoremap <Esc># :set number!<CR>
nnoremap <Insert> i
inoremap <Insert> <Esc>

nnoremap <C-s> <C-u>
nnoremap <C-d> <C-d>

augroup FuncDefOnly
  autocmd!
  autocmd FileType c syntax off
  autocmd FileType c syntax match MyFuncDef /\<\h\w*\ze\s*(/ containedin=ALL
  autocmd FileType c syntax match MyNotFuncDef /;\s*$/
  autocmd FileType c syntax match MyFuncLine /^\s*[a-zA-Z_][a-zA-Z0-9_\s\*]*\<\h\w*\ze\s*(.\{-})\s*$/ contains=MyFuncDef
  autocmd FileType c syntax clear MyFuncDef
  autocmd FileType c syntax match MyFuncDef /\<\h\w*\ze\s*(/ contained
  autocmd FileType c highlight MyFuncDef ctermfg=Cyan cterm=bold guifg=Cyan gui=bold
augroup END

" Вкладки и размер окон
nnoremap <F2> :tab split<CR>
nnoremap <F3> :tabclose<CR>
nnoremap <kMultiply> :vertical resize +5<CR>
nnoremap <kMinus> :vertical resize -5<CR>
nnoremap * :vertical resize +5<CR>
nnoremap - :vertical resize -5<CR>
function! ToggleLogTab()
  if expand('%:t') ==# fnamemodify(g:log_file, ':t') && tabpagenr('$') > 1
    let l:target_tab = s:log_origin_tab
    tabclose
    if l:target_tab >= 1 && l:target_tab <= tabpagenr('$')
      execute l:target_tab . 'tabnext'
    endif
    return
  endif

  let s:log_origin_tab = tabpagenr()
  execute 'tabedit ' . fnameescape(g:log_file)
  setlocal readonly nomodifiable
  normal! G
endfunction

command! Log call ToggleLogTab()
nnoremap <silent> <F4> :Log<CR>
