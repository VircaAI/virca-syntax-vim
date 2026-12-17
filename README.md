# VIRCA syntax for Vim

Highlighting for ActionBook (`.book` (`.act`)), ActionFlow (`.flow`) and ActionPage (`.page` (`.actdoc`)).

| Files | filetype | Syntax |
|---|---|---|
| `.book`, `.act` | `actionbook` | `syntax/actionbook.vim` |
| `.flow` | `actionflow` | `syntax/actionflow.vim` (loads `actionbook.vim`, swaps the builtin list) |
| `.page`, `.actdoc` | `actionpage` | `syntax/actionpage.vim` (vim's `markdown.vim` + `actionbook.vim` inside `{% %}` / `{%= %}`) |

`ftdetect/virca.vim` uses `set filetype=` (not `setfiletype`) because vim's runtime already detects
`.page` as `mallard`.

This is a hand port of the VS Code grammars in `../virca-syntax-vscode` (the single source) with the same
behavior: `STEP` options (`lock`, `wait`, `nowait`, `timeout`), flow builtins
(`book_start book_wait book_run book_status book_cancel`, no `handoff inspect`), page functions
(`table chart value callout fmt md_escape print query`), natives that pages do not have shown as plain
calls, ```` ``` ```` fences and inline `` `code` `` left raw, `\{%` as a literal, and `%}` inside a string
not closing a tag.

In a syntax file, of two items that start at the same position the one defined later wins; keep the
order described at the top of `syntax/actionbook.vim` when adding items.

## Install

```sh
# vim 8+ packages
mkdir -p ~/.vim/pack/virca/start && ln -s "$PWD" ~/.vim/pack/virca/start/virca-syntax
# or copy the folders
cp -R ftdetect ftplugin syntax ~/.vim/
```

Remove older copies of these files (or another plugin that claims `.act` / `.actdoc`) first: the
`ftdetect` that runs last wins.

## Check

```sh
vim -Nu NONE -i NONE -es --cmd "set rtp^=$PWD" --cmd "filetype plugin on" --cmd "syntax on" \
  -c 'echo &ft synIDattr(synID(11, 3, 1), "name")' -c 'qa!' ../virca-syntax-vscode/samples/example.book
```

License: Apache-2.0 (`SPDX-License-Identifier: Apache-2.0`).

## License

Copyright (c) 2026 WhaTap Labs. The copyright is held by WhaTap Labs.
Licensed under the Apache License 2.0; see [LICENSE](LICENSE) and [NOTICE](NOTICE).
