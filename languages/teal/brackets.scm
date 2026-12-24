("(" @open ")" @close)
("[" @open "]" @close)
("{" @open "}" @close)
(typeargs "<" @open ">" @close)

; String delimiters are scanner tokens, not literal quote nodes.
((string start: "short_string_start" @open end: "short_string_end" @close)
 (#set! rainbow.exclude))
((string start: "long_string_start" @open end: "long_string_end" @close)
 (#set! rainbow.exclude))
