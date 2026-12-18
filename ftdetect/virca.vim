" SPDX-License-Identifier: Apache-2.0
" VIRCA: ActionBook (.book, .act), ActionFlow (.flow), ActionPage (.page, .actdoc).
" Forced with "set filetype=": vim's runtime already claims .page (mallard).
autocmd BufRead,BufNewFile *.book,*.act set filetype=actionbook
autocmd BufRead,BufNewFile *.flow set filetype=actionflow
autocmd BufRead,BufNewFile *.page,*.actdoc set filetype=actionpage
