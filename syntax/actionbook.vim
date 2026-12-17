" SPDX-License-Identifier: Apache-2.0
" Copyright (c) 2026 WhaTap Labs
" Vim syntax file
" Language: VIRCA ActionBook (.book, .act)
" Keywords follow crates/actionbook/src/parser.rs; builtins are NATIVES in crates/actionbook/src/natives.rs.
"
" Items that start at the same position: the one defined later wins. So the order is operators and
" brackets -> function calls -> keywords and builtins -> numbers -> strings and text blocks -> comments
" (a comment's / must win over the division operator). syntax/actionflow.vim and syntax/actionpage.vim
" load this file and add their own items after it.

if exists("b:current_syntax")
  finish
endif

" Operators
syntax match actionbookOperator /[+\-*/%=<>!?:]/
syntax match actionbookOperator /&&\|||\|==\|!=\|<=\|>=/

" Brackets
syntax match actionbookBracket /[{}\[\]()]/

" Function calls (functions from imported YAML function files are plain calls)
syntax match actionbookFunction /\<[a-zA-Z_][a-zA-Z0-9_]*\ze\s*(/

" STEP "title" (lock = ..., wait = ..., nowait = ..., timeout = ...)
syntax match actionbookStepOption /\%([(,]\s*\)\@<=\<\(lock\|wait\|nowait\|timeout\)\>\ze\s*=[^=]/

" ACTION / STEP / ROLLBACK (any case)
syntax match actionbookBlock /\c\<\(ACTION\|STEP\|ROLLBACK\)\>/

" Control flow
syntax match actionbookControl /\<\(if\|else\|for\|in\|break\)\>/

" Storage / import
syntax match actionbookStorage /\<let\>/
syntax match actionbookImport /\<import\>/

" Language variables
syntax match actionbookLanguage /\<\(this\|parent\)\>/

" Boolean and null
syntax match actionbookBoolean /\<\(true\|false\)\>/
syntax match actionbookNull /\<null\>/

" Builtin (native) functions: NATIVES
syntax match actionbookBuiltin /\<\(log\|info\|warn\|fatal\|report\|ok\|done\|fail\|handoff\|option\|sleep\|len\|str\|num\|is_none\|is_null\|is_bool\|is_number\|is_string\|is_array\|is_struct\|type\|first\|last\|param\|has_param\|params\|meta\|arr_contains\|arr_find\|arr_find_last\|arr_filter\|arr_count\|arr_index\|arr_add\|arr_add_all\|arr_remove\|arr_sort\|arr_reverse\|arr_unique\|arr_where\|arr_find_where\|arr_pluck\|arr_slice\|arr_group\|arr_max\|arr_min\|arr_copy\|arr_deep_copy\|str_contains\|str_starts_with\|str_ends_with\|str_index_of\|str_replace\|str_replace_all\|str_split\|str_join\|str_trim\|str_lower\|str_upper\|str_substr\|str_match\|abs\|min\|max\|round\|ceil\|floor\|clamp\|avg\|sum\|pct\|now\|now_sec\|format_time\|elapsed\|json_parse\|json_str\|json_pretty\|json_get\|ai_ask\|ai_struct\|inspect\|yaml_parse\|yaml_str\|properties_parse\|properties_str\|xml_parse\|xml_str\|xml_get\|has_key\|get\|set\|merge\|keys\|values\|struct_get\|struct_has\|struct_keys\|struct_values\|struct_set\|struct_del\|struct_merge\|struct_copy\|struct_deep_copy\)\ze\s*(/

" Numbers
syntax match actionbookNumber /\<\d\+\(\.\d\+\)\?\>/

" Strings: one line, \x escapes
syntax match actionbookEscape /\\./ contained
syntax region actionbookString start=/"/ skip=/\\./ end=/"\|$/ oneline contains=actionbookEscape
" Text block """...""" (multi-line), defined after String so it wins at """
syntax region actionbookTextBlock start=/"""/ end=/"""/ contains=actionbookEscape

" Comments, defined last so they win over the / operator
syntax match actionbookComment /\/\/.*$/ contains=NONE
syntax region actionbookCommentBlock start=/\/\*/ end=/\*\// contains=NONE
" Header doc comment /** @name = ... */
syntax match actionbookDocTag /@\w\+/ contained
syntax region actionbookDocComment start=/\/\*\*/ end=/\*\// contains=actionbookDocTag

" Soft color scheme (muted tones)
highlight actionbookBlock       ctermfg=131 guifg=#af5f5f cterm=bold gui=bold
highlight actionbookControl     ctermfg=139 guifg=#af87af
highlight actionbookStorage     ctermfg=67  guifg=#5f87af
highlight actionbookImport      ctermfg=67  guifg=#5f87af
highlight actionbookLanguage    ctermfg=137 guifg=#af875f
highlight actionbookBoolean     ctermfg=67  guifg=#5f87af
highlight actionbookNull        ctermfg=102 guifg=#878787
highlight actionbookBuiltin     ctermfg=108 guifg=#87af87
highlight actionbookFunction    ctermfg=179 guifg=#d7af5f
highlight actionbookStepOption  ctermfg=173 guifg=#d7875f
highlight actionbookNumber      ctermfg=173 guifg=#d7875f
highlight actionbookString      ctermfg=107 guifg=#87af5f
highlight actionbookTextBlock   ctermfg=107 guifg=#87af5f
highlight actionbookEscape      ctermfg=173 guifg=#d7875f
highlight actionbookComment     ctermfg=102 guifg=#878787 cterm=italic gui=italic
highlight actionbookCommentBlock ctermfg=102 guifg=#878787 cterm=italic gui=italic
highlight actionbookDocComment  ctermfg=102 guifg=#878787 cterm=italic gui=italic
highlight actionbookDocTag      ctermfg=137 guifg=#af875f cterm=bold gui=bold
highlight actionbookOperator    ctermfg=247 guifg=#9e9e9e
highlight actionbookBracket     ctermfg=246 guifg=#949494

let b:current_syntax = "actionbook"
