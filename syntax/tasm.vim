" Vim syntax file for custom TASM assembly-like language
" Place this at: syntax/tasm.vim

if exists('b:current_syntax')
  finish
endif

syntax case match

" Comments: everything from ; to end of line.
syntax match tasmComment /;.*/ contains=@Spell

" Label definitions: :word (possibly indented)
syntax match tasmLabelDef /^\s*[:!]\h\w*/

" Label references with optional signed decimal offset, e.g. foo, foo+1, foo-12
" This intentionally focuses on lower/mixed-case symbols so opcodes can be
" highlighted separately as uppercase keywords.
syntax match tasmLabelRef /\<\h[[:alnum:]_]*\%([+-]\d\+\)\=\>/

" Immediate / literal syntax: #value, stopping at whitespace or comment.
syntax match tasmImmediate /#\S\+/ 

" Common opcode / instruction words from the sample. Add more as needed.
syntax keyword tasmOpcode CLA JMS JNZ JMP LIA LPA LRA LSA NSP SPA SRA ISP DSP SUB ADD SSA HLT RTR RTE

" Fallback for other all-caps mnemonics.
 syntax match tasmOpcodeGeneric /\<[A-Z][A-Z0-9_]*\>/

" Numbers that may appear on their own.
syntax match tasmNumber /\<\d\+\>/

highlight default link tasmComment Comment
highlight default link tasmLabelDef Function
highlight default link tasmLabelRef Identifier
highlight default link tasmImmediate Number
highlight default link tasmNumber Number
highlight default link tasmOpcode Statement
highlight default link tasmOpcodeGeneric WarningMsg

let b:current_syntax = 'tasm'
