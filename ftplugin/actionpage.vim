" SPDX-License-Identifier: Apache-2.0
if exists("b:did_ftplugin") | finish | endif
let b:did_ftplugin = 1
" Comment out a line as a template comment
setlocal commentstring={%\ /*\ %s\ */\ %}
let b:undo_ftplugin = "setl cms<"
