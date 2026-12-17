" SPDX-License-Identifier: Apache-2.0
" Copyright (c) 2026 WhaTap Labs
" Vim syntax file
" Language: VIRCA ActionPage (.page, .actdoc): Markdown + {%@ %} header, {% code %}, {%= value %}
"
" Markdown is vim's markdown syntax; {% %} and {%= %} hold ActionBook (syntax/actionbook.vim).
" Same rules as crates/actionbook/src/page/compile.rs and the VS Code grammar: a ``` fence at line
" start and inline `code` are left raw, \{% is a literal {%, and %} inside a string or text block
" does not close a tag.

if exists("b:current_syntax")
  finish
endif

runtime! syntax/markdown.vim
unlet! b:current_syntax

syntax include @actionpageActionBook syntax/actionbook.vim
unlet! b:current_syntax

" Page functions: page/functions.rs FUNCTIONS, print, and SERVER_FUNCTIONS (query) in page/mod.rs
syntax match actionpageFunction /\<\(table\|chart\|value\|callout\|fmt\|md_escape\|print\|query\)\ze\s*(/ contained
" PAGE_report\|ok\|done\|handoff\|option\|sleep\|inspect\|ai_ask\|ai_struct natives do not exist in pages: plain calls
syntax match actionpageExcluded /\<\(report\|ok\|done\|handoff\|option\|sleep\|inspect\|ai_ask\|ai_struct\)\ze\s*(/ contained

syntax match actionpageEscape /\\{%/

" {%@ … %} header
syntax match actionpageDirectiveKey /@\h\w*\ze\s*=/ contained nextgroup=actionpageDirectiveEq skipwhite
syntax match actionpageDirectiveEq /=/ contained nextgroup=actionpageDirectiveValue skipwhite
syntax match actionpageDirectiveValue /.\{-}\ze\s*\(%}\|$\)/ contained
syntax match actionpageDirectiveComment /^\s*\/\/.*$/ contained
syntax region actionpageDirective matchgroup=actionpageDirectiveDelim start=/{%@/ end=/%}/
      \ contains=actionpageDirectiveKey,actionpageDirectiveComment

" {%= value %} and {% code %} hold ActionBook. No keepend, so %} inside a string does not end them.
syntax region actionpageValue matchgroup=actionpageDelim start=/{%=/ end=/%}/ contains=actionpageFunction,actionpageExcluded,@actionpageActionBook
syntax region actionpageCode matchgroup=actionpageDelim start=/{%\ze[^=@]/ end=/%}/ contains=actionpageFunction,actionpageExcluded,@actionpageActionBook
syntax region actionpageCode matchgroup=actionpageDelim start=/{%$/ end=/%}/ contains=actionpageFunction,actionpageExcluded,@actionpageActionBook

" Templates inside headings, quotes and lists too (markdown.vim headings and quotes hold @markdownInline)
syntax cluster actionpageTemplate contains=actionpageEscape,actionpageDirective,actionpageValue,actionpageCode
syntax cluster markdownInline add=@actionpageTemplate

" Inline code and ``` fences stay raw: defined after the templates so they win at the same position
syntax region actionpageInlineCode start=/`/ end=/`\|$/ oneline
syntax region actionpageFence start=/^```/ end=/^```.*$/

" GFM tables, alerts and horizontal rules
syntax match actionpageRule /^\s*\(-\{3,}\|\*\{3,}\|_\{3,}\)\s*$/
syntax match actionpageTableSep /|/
syntax match actionpageTableRule /^\s*|\?\s*:\?-\{3,}:\?\s*\(|\s*:\?-\{3,}:\?\s*\)*|\?\s*$/
syntax match actionpageAlert /^\s*>\s*\[!\(NOTE\|TIP\|IMPORTANT\|WARNING\|CAUTION\)\]/

highlight actionpageDelim            ctermfg=168 guifg=#d75f87 cterm=bold gui=bold
highlight actionpageDirectiveDelim   ctermfg=168 guifg=#d75f87 cterm=bold gui=bold
highlight actionpageDirectiveKey     ctermfg=137 guifg=#af875f cterm=bold gui=bold
highlight link actionpageDirectiveEq      Operator
highlight link actionpageDirectiveValue   String
highlight link actionpageDirectiveComment Comment
highlight actionpageFunction         ctermfg=72  guifg=#5faf87 cterm=bold gui=bold
highlight link actionpageExcluded    actionbookFunction
highlight actionpageEscape           ctermfg=173 guifg=#d7875f
highlight link actionpageInlineCode  markdownCode
highlight link actionpageFence       markdownCodeBlock
highlight actionpageTableSep         ctermfg=246 guifg=#949494
highlight actionpageTableRule        ctermfg=246 guifg=#949494
highlight link actionpageRule       markdownRule
highlight actionpageAlert            ctermfg=173 guifg=#d7875f cterm=bold gui=bold

let b:current_syntax = "actionpage"
