" Ryan's Vim configuration for general terminal editing.
" Install as ~/.vimrc. A full Vim installation provides the runtime files.
set nocompatible
if has("syntax")
  syntax enable
endif

" Navigation and feedback.
set number
set cursorline
set scrolloff=4
set showcmd
set laststatus=2
set splitbelow splitright
set wildmenu

" Lowercase searches ignore case. An uppercase letter makes them case-sensitive.
set incsearch hlsearch ignorecase smartcase
nnoremap <silent> <Space>h :nohlsearch<CR>

" Open Vim's built-in file browser with Space then e.
nnoremap <silent> <Space>e :Explore<CR>
