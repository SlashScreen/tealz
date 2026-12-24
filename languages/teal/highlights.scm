; Keywords and operators
[
  "local" "global" "function" "return"
  "if" "then" "elseif" "else" "end"
  "for" "in" "do" "while" "repeat" "until"
  "type" "record" "interface" "enum" "macroexp"
  "is" "where" "metamethod"
  (break) (userdata)
] @keyword

(goto "goto" @keyword (identifier) @label)
(label) @label

[(op) "=" "as" "|"] @operator

; Types: capture names rather than entire expressions so generic arguments
; and punctuation can be highlighted independently.
(record_declaration name: (identifier) @type)
(interface_declaration name: (identifier) @type)
(enum_declaration name: (identifier) @type)
(type_declaration name: (identifier) @type)
(typedef name: (identifier) @type)
(typearg name: (identifier) @type)
(type_index (identifier) @type)

(simple_type name: (identifier) @type)

((simple_type name: (identifier) @type.builtin)
 (#any-of? @type.builtin "any" "boolean" "integer" "nil" "number" "string" "thread"))

; Declarations, calls and member names
(var_declarators (var name: (identifier) @variable))
(arg name: (identifier) @variable.parameter)
(attribute) @attribute
(field key: (identifier) @property)
(table_entry key: (identifier) @property)
(index key: (identifier) @property)

(function_statement name: (identifier) @function)
(table_function_name entry: (identifier) @function .)
(table_function_name method: (identifier) @function)
(function_call called_object: (identifier) @function)
(function_call called_object: (index key: (identifier) @function))
(function_call called_object: (method_index key: (identifier) @function))

; Literals and punctuation
; Tealdoc's explicit markers leave ordinary long comments untouched.
((comment) @comment
 (#not-match? @comment "^(---|--\\[=*\\[--)"))
((comment) @comment @comment.doc
 (#match? @comment.doc "^(---|--\\[=*\\[--)"))
(shebang_comment) @comment
(boolean) @boolean
[(nil) (varargs)] @constant.builtin
(number) @number
(string) @string
(escape_sequence) @string.escape

["(" ")" "[" "]" "{" "}"] @punctuation.bracket
(typeargs ["<" ">"] @punctuation.bracket)
["," "." ":" ";" "::"] @punctuation.delimiter
