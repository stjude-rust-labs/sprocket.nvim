if exists("b:current_syntax")
  finish
endif

" Version declaration
syn keyword wdlVersion version

" Keywords - declarations
syn keyword wdlKeyword task workflow struct enum object nextgroup=wdlIdentifier skipwhite

" Keywords - imports (no `nextgroup`: a source may be a symbolic module path
" such as `openwdl/csvkit`, which is not a declaration name)
syn keyword wdlKeyword import

" Keywords - blocks
syn keyword wdlBlock input output command runtime meta parameter_meta
syn keyword wdlBlock requirements hints validation

" Keywords - control flow
syn keyword wdlKeyword call after scatter if then else

" Keywords - modifiers
syn keyword wdlKeyword as alias from in env

" Types
syn keyword wdlType String Int Float Boolean File Directory
syn keyword wdlType Array Map Pair Object None

" Constants
syn keyword wdlConstant true false null
syn keyword wdlConstant left right

" Identifiers (for task/workflow/struct names)
syn match wdlIdentifier /\<[A-Za-z][A-Za-z0-9_]*\>/ contained

" Numbers (a leading `-` is a unary operator, not part of the literal)
" Decimal integers; this also matches legacy octal such as `0755`
syn match wdlNumber /\<\d\+\>/
" Hex, octal, and binary integers
syn match wdlNumber /\<0[xX][0-9a-fA-F]\+\>/
syn match wdlNumber /\<0[oO][0-7]\+\>/
syn match wdlNumber /\<0[bB][01]\+\>/
" Floats: `1e3`, `1.`, `1.0`, `1.25e-3`, `.5`, `.5e2`
syn match wdlNumber /\<\d\+[eE][+-]\?\d\+\>/
syn match wdlNumber /\<\d\+\.\d*\%([eE][+-]\?\d\+\)\?[[:alnum:]_.]\@!/
syn match wdlNumber /[[:alnum:]_.]\@1<!\.\d\+\%([eE][+-]\?\d\+\)\?\>/

" Strings
syn region wdlString start=/"/ skip=/\\"/ end=/"/ contains=wdlEscape,wdlPlaceholder
syn region wdlString start=/'/ skip=/\\'/ end=/'/ contains=wdlEscape

" Heredoc command blocks
syn region wdlCommand start=/<<</ end=/>>>/ contains=wdlEscape,wdlPlaceholder
syn region wdlCommandBrace start=/command\s*{/ end=/}/ contains=wdlEscape,wdlPlaceholder

" Placeholders
syn region wdlPlaceholder start=/\~{/ end=/}/ contained contains=wdlPlaceholder
syn region wdlPlaceholder start=/\${/ end=/}/ contained contains=wdlPlaceholder

" Escape sequences
syn match wdlEscape /\\[\\nrt'\"~$]/ contained
syn match wdlEscape /\\[0-7]\{3}/ contained
syn match wdlEscape /\\x[0-9a-fA-F]\{2}/ contained
syn match wdlEscape /\\u[0-9a-fA-F]\{4}/ contained
syn match wdlEscape /\\U[0-9a-fA-F]\{8}/ contained

" Comments
syn match wdlComment /#.*$/

" Operators
syn match wdlOperator /[+\-*/%=<>!&|]/
syn match wdlOperator /==/
syn match wdlOperator /!=/
syn match wdlOperator /<=/
syn match wdlOperator />=/
syn match wdlOperator /&&/
syn match wdlOperator /||/

" Braces and brackets
syn match wdlBracket /[{}\[\]()]/

" Highlighting links
hi def link wdlVersion PreProc
hi def link wdlKeyword Keyword
hi def link wdlBlock Statement
hi def link wdlType Type
hi def link wdlConstant Constant
hi def link wdlIdentifier Function
hi def link wdlNumber Number
hi def link wdlString String
hi def link wdlCommand String
hi def link wdlCommandBrace String
hi def link wdlPlaceholder Special
hi def link wdlEscape SpecialChar
hi def link wdlComment Comment
hi def link wdlOperator Operator
hi def link wdlBracket Delimiter

let b:current_syntax = "wdl"
