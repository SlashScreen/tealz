; The config outdents clause headers. Restart the body indent after each header.
(if_statement "then" @start "end" @end) @indent

(if_statement
  (elseif_block "then" @start)
  . [ (elseif_block "elseif" @end) (else_block "else" @end) "end" @end ]) @indent
(if_statement (else_block "else" @start) "end" @end) @indent

(do_statement "end" @end) @indent
(for_body "end" @end) @indent
(while_body "end" @end) @indent
(repeat_statement "until" @end) @indent

(function_statement body: (function_body "end" @end)) @indent
(anon_function body: (function_body "end" @end)) @indent
(macroexp_statement body: (macroexp_body "end" @end)) @indent
(macroexp_declaration body: (macroexp_body "end" @end)) @indent

(record_declaration (record_body "end" @end)) @indent
(interface_declaration (interface_body "end" @end)) @indent
(enum_declaration (enum_body "end" @end)) @indent
(anon_record (record_body "end" @end)) @indent
(anon_interface (interface_body "end" @end)) @indent
(type_declaration (enum_body "end" @end)) @indent
(typedef (enum_body "end" @end)) @indent

(_ "(" @start ")" @end) @indent
(_ "[" @start "]" @end) @indent
(_ "{" @start "}" @end) @indent
(typeargs "<" @start ">" @end) @indent
