"-------------------------------------------------------------------------------
" vimrc - This file will be used for both vim and gvim ( unix + win32 )
"-------------------------------------------------------------------------------
" Only do this for Vim version 5.0 and later.
set nocompatible        " Don't try to be VI - must come first
if version >= 500
hi Statement  cterm=bold ctermfg=Red        gui=bold guifg=blue
hi Type       cterm=NONE ctermfg=Red        gui=bold guifg=blue

    syntax on               " Switch on syntax highlighting.
    

    set mousehide           " Hide the mouse pointer while typing
    set cindent             " 'c' indenting - good for perl and java too
    set shiftwidth=4        " shift width - studies say 4 is easiest to read
    set tabstop=4           " tab stop - studies say 4 is easiest to read
    set laststatus=2        " laststatus - status bar along the bottom
    set ruler               " This is the cursor location in statusbar
    set ignorecase          " Ignores case in text searches
    set smartcase           " case-sensitive when uppercase is typed
    set hlsearch            " Switch on search pattern highlighting.
    set incsearch           " Highlight search as you type
    set visualbell          " turns off the mind bending 'binging'

    augroup filetype_settings
      autocmd!
      autocmd Filetype ruby setlocal ts=2 sts=2 sw=2 expandtab
      autocmd Filetype coffee setlocal ts=2 sts=2 sw=2 expandtab
      autocmd Filetype haml setlocal ts=2 sts=2 sw=2 expandtab
      autocmd Filetype elm setlocal ts=2 sts=2 sw=2 expandtab
      autocmd Filetype haskell setlocal ts=2 sts=2 sw=2 expandtab  commentstring=--\ %s
      autocmd Filetype python setlocal ts=2 sts=2 sw=2 expandtab
      autocmd FileType javascript setlocal commentstring=//\ %s
      autocmd FileType typescript setlocal formatprg=prettier\ --parser\ typescript
    augroup END

    set expandtab " lets just make this the default

    nmap <C-S-V> "+gP
    imap <C-S-V> <ESC><C-S-V>a
    vmap <C-S-C> "+y
"    set shellpipe="|& tee "
    if has("gui_running")
        set lines=40
        set columns=195

    else
        "set term=screen-256color
        set mouse=a
        set ttymouse=xterm2
    endif


    highlight Normal     guibg=grey90  guifg=Black   term=NONE
    highlight Cursor     guibg=Green   guifg=NONE    ctermfg=Green  ctermbg=NONE 
    highlight NonText    gui=NONE      guibg=grey90
    highlight Constant   gui=NONE      guibg=grey90
    highlight Special    gui=NONE      guibg=grey90

    highlight StatusLine    guifg=Red  guibg=White ctermfg=Red   ctermbg=White
    highlight StatusLineNC guifg=Green guibg=Black ctermfg=Green ctermbg=Black
    highlight Search guifg=Black guibg=Yellow ctermfg=Black ctermbg=Yellow
    highlight Comment ctermfg=blue
    if has("gui_running")
        colorscheme darkblue
        " hide the toolbar
        set guioptions-=T
        " Make shift-insert work like in Xterm
        map <S-Insert> <MiddleMouse>
        map! <S-Insert> <MiddleMouse>

        nmap <S-Insert> "+gP
        imap <S-Insert> <ESC><C-S-V>a
        vmap <C-Insert> "+y
    else
        " Make shift-insert work like in Xterm
        map <S-Insert> <MiddleMouse>
        map! <S-Insert> <MiddleMouse>

        nmap <S-Insert> "*p
        imap <S-Insert> <ESC><C-S-V>a
        vmap <C-Insert> "*y

        " copies to system clipboard (WSL only)
        if executable('clip.exe')
            vmap <C-Insert> :w !clip.exe<CR>
        endif
    endif

    " Control / to clear last search
    noremap <silent> <c-_> :let @/ = ""<CR>

    " Map Ctrl-W to leader w 
    nnoremap <Leader>w <C-w>
    noremap <Leader>- :Commentary<cr>

    " Map Ctrl-S to save
    "noremap <silent> <C-S>          :update<CR>
    "vnoremap <silent> <C-S>         <C-C>:update<CR>
    "inoremap <silent> <C-S>         <C-O>:update<CR>

    noremap <C-S>          :update<CR>
    vnoremap <C-S>         <C-C>:update<CR>
    inoremap <C-S>         <C-O>:update<CR>

    set writebackup
    "---------------------------------------------------------------------------
    " Win32 - put Win32 specific "stuff" here.
    "---------------------------------------------------------------------------
    if has("win32")
        set ssl
        " Fixedsys 10pt looks nice on all the windows computers I use
        set guifont=Fixedsys:h10
        set fileformat=unix     " fileformat = ff is the cr/lf issue.
        set dir=>c:\\temp\\     " temp directory, defaults to \temp I think
        set backupdir=>c:\\temp\\   " same as directory
        set shell=bash          " for commands like "make" and "shell"

        source $VIMRUNTIME/mswin.vim
        behave mswin
    else
        " This looks nices where ever I run unix'ish OS's
"       set guifont=-adobe-courier-medium-r-normal--12-120-75-75-m-70-iso8859-1
        if !isdirectory(expand('~/.tmp'))
          call mkdir(expand('~/.tmp'), 'p')
        endif
        set backupdir=~/.tmp
        set dir=~/.tmp
    endif

    "---------------------------------------------------------------------------
    " unix - put the un*x specific "stuff" here
    "---------------------------------------------------------------------------
    if has("unix")
    endif
" got the next couple of lines from the vim mailing group c/o
" :Freddy Vulto <fvu@fvu.myweb.nl>
"   set shell=D:\\Programs\\DjGpp\\bash.bat
"set shell=c:\\programs\\cygwin\\bash.bat
"   set shellcmdflag=-c
""   set shellredir=>%s\ 2>&1
"   set shellredir=">%s 2>&1"
"   set shellxquote=\"


endif

"set writebackup
" Sourse the .exrc "Mappings"
" :source ~/.exrc
set nowrap

set number " line numbers

set splitbelow " default for sp will be to open the split below
set splitright " default for vs will be to open the split to the right

if exists('$TMUX')
   " tmux will only forward escape sequences to the terminal if surrounded by a DCS sequence
   let &t_SI .= "\<Esc>Ptmux;\<Esc>\<Esc>[5 q\<Esc>\\"
   let &t_EI .= "\<Esc>Ptmux;\<Esc>\<Esc>[0 q\<Esc>\\"
   autocmd VimLeave * silent !echo -ne "\033Ptmux;\033\033[0 q\033\\"

   nnoremap <C-p> "+p

   " copies to system clipboard (WSL only)
   if executable('clip.exe')
      "vmap <C-Insert> :w !clip.exe<CR>
      vmap <C-Insert> :'<,'>w !clip.exe<CR>
      vnoremap <C-y> :'<,'>w !clip.exe<CR>

      " copy selection to tmux buffer
      "vnoremap <leader>tc y<cr>:call system("tmux load-buffer -", @0)<cr>gv
      "nnoremap <leader>tp :let @0 = system("tmux save-buffer -")<cr>"0p<cr>g;
      vnoremap  <leader>tc :w !clip.exe<CR>
   endif
endif

" this is stupid hack for windows terminal (cursors) - idk if it is colbbering the thing above for tmux but
" it seems to work in both. gd annoying though
" https://github.com/microsoft/terminal/issues/68#issuecomment-596166837
if &term == 'win32'
        let &t_ti.=" \e[1 q"
        let &t_SI.=" \e[5 q-- INSERT --"
        let &t_EI.=" \e[1 q"
        let &t_te.=" \e[0 q"
else
        let &t_ti.="\e[1 q"
        let &t_SI.="\e[5 q"
        let &t_EI.="\e[1 q"
        let &t_te.="\e[0 q"
endif


" Shortcut to rapidly toggle `set list`
   nmap <leader>l :set list!<CR>


" Use the same symbols as TextMate for tabstops and EOLs
set encoding=utf-8
set listchars=tab:▸\ ,eol:¬,space:·,trail:·
set signcolumn=yes


" Set tabstop, softtabstop and shiftwidth to the same value
command! -nargs=* Stab call Stab()
function! Stab()
  let l:tabstop = 1 * input('set tabstop = softtabstop = shiftwidth = ')
  if l:tabstop > 0
    let &l:sts = l:tabstop
    let &l:ts = l:tabstop
    let &l:sw = l:tabstop
  endif
  call SummarizeTabs()
endfunction

function! SummarizeTabs()
  try
    echohl ModeMsg
    echon 'tabstop='.&l:ts
    echon ' shiftwidth='.&l:sw
    echon ' softtabstop='.&l:sts
    if &l:et
      echon ' expandtab'
    else
      echon ' noexpandtab'
    endif
  finally
    echohl None
  endtry
endfunction

"    Haskell hlint reformatting
"    Leader-to - Apply one hint at cursor position
"    Leader-ta - Apply all suggestions in the file

call plug#begin('~/.vim/plugged')
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'mpickering/hlint-refactor-vim'
Plug 'tpope/vim-commentary'
call plug#end()

" used by the coc <TAB> mapping below
function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" <Tab> accepts the highlighted completion (VS Code style), applying
" auto-imports; move through the menu with <C-n> / <C-p>
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#confirm() :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm() : "\<CR>"

" coc language server mappings (Haskell via HLS, see .vim/coc-settings.json)
nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gr <Plug>(coc-references)
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)
nmap <leader>rn <Plug>(coc-rename)
nmap <leader>ca <Plug>(coc-codeaction-cursor)
nmap <leader><tab> <Plug>(coc-codeaction-cursor)
nnoremap <silent> K :call CocActionAsync('doHover')<CR>
nmap <leader>cl <Plug>(coc-codelens-action)
nmap <leader>f <Plug>(coc-format)
nmap <leader>qf <Plug>(coc-fix-current)     " apply the fix for this line's warning in one step

" \sb: stack build (regenerates kata.cabal), then restart HLS
"-- nnoremap <leader>sb :!stack build --test --no-run-tests<CR>:CocRestart<CR>

nnoremap <silent> <leader>sb :call <SID>StackBuild()<CR>

nmap <silent> gy <Plug>(coc-type-definition) " jump to the type's definition
xmap if <Plug>(coc-funcobj-i)                " text objects: vif / daf
omap if <Plug>(coc-funcobj-i)                "   select or delete a whole function
xmap af <Plug>(coc-funcobj-a)
omap af <Plug>(coc-funcobj-a)

" project root = the directory containing stack.yaml, searching upwards
function! s:StackRoot() abort
  let l:yaml = findfile('stack.yaml', expand('%:p:h') . ';')
  return empty(l:yaml) ? '' : fnamemodify(l:yaml, ':p:h')
endfunction

" \sb: stack build in the background, then restart HLS if it succeeded
function! s:StackBuildDone(root, job, status) abort
  if a:status == 0
    " restart ghcid (it watches this file via --restart=.ghcid-restart)
    call writefile([localtime()], a:root . '/.ghcid-restart')
    CocRestart
    echo "stack build OK, HLS restarted"
  else
    echohl ErrorMsg
    echo "stack build failed (exit " . a:status . "), see ghcid or :!stack build"
    echohl None
  endif
endfunction

function! s:StackBuild() abort
  let l:root = s:StackRoot()
  if empty(l:root)
      echohl ErrorMsg | echo "no stack.yaml found above this file" | echohl None
      return 
  endif
  echo "stack build running..."
  call job_start(['stack', 'build', '--test', '--no-run-tests'], {
        \ 'cwd': l:root,
        \ 'out_io': 'null', 'err_io': 'null',
        \ 'exit_cb': function('s:StackBuildDone', [l:root])})
endfunction


" coc popups: dark background so diagnostic text is readable
" (the default links to Pmenu, which is light grey under yellow warning text)
function! s:CocColors() abort
  highlight CocFloating     ctermbg=236 ctermfg=252 guibg=#303030 guifg=#d0d0d0
  highlight CocErrorFloat   ctermbg=236 ctermfg=210 guibg=#303030 guifg=#ff8787
  highlight CocWarningFloat ctermbg=236 ctermfg=221 guibg=#303030 guifg=#ffd75f
  highlight CocInfoFloat    ctermbg=236 ctermfg=117 guibg=#303030 guifg=#87d7ff
  highlight CocHintFloat    ctermbg=236 ctermfg=151 guibg=#303030 guifg=#afd7af
endfunction
augroup coc_colors
  autocmd!
  autocmd ColorScheme * call s:CocColors()
augroup END
call s:CocColors()

