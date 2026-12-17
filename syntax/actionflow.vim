" SPDX-License-Identifier: Apache-2.0
" Copyright (c) 2026 WhaTap Labs
" Vim syntax file
" Language: VIRCA ActionFlow (.flow)
" The ActionBook language with FLOW_NATIVES added and FLOW_EXCLUDED removed
" (crates/actionbook/src/natives.rs).

if exists("b:current_syntax")
  finish
endif

runtime! syntax/actionbook.vim
unlet! b:current_syntax

" Replace the builtin list. Defined after actionbookFunction, so it still wins at a call.
syntax clear actionbookBuiltin
syntax match actionbookBuiltin /\<\(log\|info\|warn\|fatal\|report\|ok\|done\|fail\|option\|sleep\|len\|str\|num\|is_none\|is_null\|is_bool\|is_number\|is_string\|is_array\|is_struct\|type\|first\|last\|param\|has_param\|params\|meta\|arr_contains\|arr_find\|arr_find_last\|arr_filter\|arr_count\|arr_index\|arr_add\|arr_add_all\|arr_remove\|arr_sort\|arr_reverse\|arr_unique\|arr_where\|arr_find_where\|arr_pluck\|arr_slice\|arr_group\|arr_max\|arr_min\|arr_copy\|arr_deep_copy\|str_contains\|str_starts_with\|str_ends_with\|str_index_of\|str_replace\|str_replace_all\|str_split\|str_join\|str_trim\|str_lower\|str_upper\|str_substr\|str_match\|abs\|min\|max\|round\|ceil\|floor\|clamp\|avg\|sum\|pct\|now\|now_sec\|format_time\|elapsed\|json_parse\|json_str\|json_pretty\|json_get\|ai_ask\|ai_struct\|yaml_parse\|yaml_str\|properties_parse\|properties_str\|xml_parse\|xml_str\|xml_get\|has_key\|get\|set\|merge\|keys\|values\|struct_get\|struct_has\|struct_keys\|struct_values\|struct_set\|struct_del\|struct_merge\|struct_copy\|struct_deep_copy\|book_start\|book_wait\|book_run\|book_status\|book_cancel\)\ze\s*(/

let b:current_syntax = "actionflow"
