" SPDX-License-Identifier: Apache-2.0
" Copyright (c) 2026 WhaTap Labs
if exists("b:did_ftplugin") | finish | endif
let b:did_ftplugin = 1
" Comment out a line as a template comment
setlocal commentstring={%\ /*\ %s\ */\ %}
let b:undo_ftplugin = "setl cms<"
