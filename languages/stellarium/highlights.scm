; Generated from tree-sitter-stellarium/queries/highlights.scm. Do not edit manually.

; Keywords
[
  "var"
  "let"
  "const"
  "function"
  "return"
  "if"
  "else"
  "for"
  "while"
  "do"
  "switch"
  "case"
  "default"
  "break"
  "continue"
  "try"
  "catch"
  "finally"
  "throw"
  "debugger"
  "with"
  "new"
  "class"
  "extends"
  "static"
  "delete"
  "typeof"
  "void"
  "in"
  "instanceof"
] @keyword

; Boolean literals
(true) @boolean
(false) @boolean

; Null and undefined
(null) @constant.builtin
(undefined) @constant.builtin

; This keyword
(this) @variable.builtin

; Functions
(function_declaration
  name: (identifier) @function)

(function_expression
  name: (identifier) @function)

; Method definitions. Property names stay non-lexical; computed names stay expressions.
(method_definition
  name: (property_identifier) @function.method)

(method_definition
  name: (string) @function.method)

; Classes
(class_declaration
  name: (identifier) @type)

(class
  name: (identifier) @type)

(super) @keyword

(meta_property) @keyword

; Function calls
(call_expression
  function: (identifier) @function.call)

(call_expression
  function: (member_expression
    property: (property_identifier) @function.method.call))

; Stellarium API objects (built-in globals)
(identifier) @variable

; Stellarium built-in functions - highlight include() calls
(call_expression
  function: (identifier) @function.builtin
  (#eq? @function.builtin "include"))

; Property identifiers
(property_identifier) @property

; Shorthand properties are lexical references, not keys.
(shorthand_property_identifier) @variable

; Parameters. Binding positions only; a default initializer is not a parameter.
(formal_parameters
  (identifier) @variable.parameter)

(formal_parameters
  (rest_pattern
    (identifier) @variable.parameter))

(formal_parameters
  (assignment_pattern
    left: (identifier) @variable.parameter))

(formal_parameters
  (object_pattern
    (shorthand_property_identifier_pattern) @variable.parameter))

(formal_parameters
  (object_pattern
    (pair_pattern
      value: (identifier) @variable.parameter)))

(formal_parameters
  (object_pattern
    (object_assignment_pattern
      left: (shorthand_property_identifier_pattern) @variable.parameter)))

(formal_parameters
  (object_pattern
    (rest_pattern
      (identifier) @variable.parameter)))

(formal_parameters
  (array_pattern
    (identifier) @variable.parameter))

(formal_parameters
  (array_pattern
    (rest_pattern
      (identifier) @variable.parameter)))

(formal_parameters
  (array_pattern
    (assignment_pattern
      left: (identifier) @variable.parameter)))

(arrow_function
  parameter: (identifier) @variable.parameter)

; Yield, arrows, and generators
(yield_expression
  "yield" @keyword)

(arrow_function
  "=>" @operator)

(generator_function
  "*" @keyword)

(generator_function_declaration
  "*" @keyword)

(generator_function
  name: (identifier) @function)

(generator_function_declaration
  name: (identifier) @function)

; Variables in declarations
(variable_declarator
  name: (identifier) @variable)

; Strings
(string
  (string_fragment) @string)

; Escape sequences. Template escapes use the same capture as string escapes.
(escape_sequence) @string.escape

; Templates. Text, substitutions, and the tag stay separate. The tag is the
; call target above, so it is not painted as template text.
(template_string
  (string_fragment) @string)

(template_string
  "`" @punctuation.special)

(template_substitution
  "${" @punctuation.special
  "}" @punctuation.special)

; `of` is contextual. `in` stays a keyword above.
(for_in_statement
  "of" @keyword)

(spread_element
  "..." @operator)

(optional_chain) @operator

; Numbers
(number) @number

; Regex
(regex
  pattern: (regex_pattern) @string.regex
  flags: (regex_flags) @string.regex)

; Comments
(comment) @comment

; Binary operators
(binary_expression
  operator: _ @operator)

; Assignment operators
(augmented_assignment_expression
  operator: _ @operator)

; Update operators
(update_expression
  operator: _ @operator)

; Ternary operators
(ternary_expression
  "?" @operator
  ":" @operator)

; Punctuation
[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

[
  ","
  "."
  ";"
] @punctuation.delimiter

; Assignment
(assignment_expression
  "=" @operator)

; Special: hash-bang line
(hash_bang_line) @comment

; Array elision is the blank between adjacent commas, or a leading comma.
; The commas are the dedicated structure; the hole has no node of its own.
(array
  "," @punctuation.delimiter
  . "," @punctuation.delimiter)

(array
  "[" @punctuation.bracket
  . "," @punctuation.delimiter)

; Labels
(statement_identifier) @label

; Case clauses
(switch_case
  "case" @keyword)

(switch_default
  "default" @keyword)

; Getter/Setter. These keywords are alternatives on one method.
(method_definition
  "get" @keyword)

(method_definition
  "set" @keyword)
