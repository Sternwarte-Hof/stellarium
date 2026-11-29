; Generated from tree-sitter-stellarium/queries/locals.scm. Do not edit manually.

; Scopes. Arrow and generator functions are function scopes.
; A separate parameter environment for non-simple parameters, and the block
; scopes of `for` and `switch`, stay in Workspace. Queries do not treat `var`
; as block-scoped. A `for…of` lexical binding also stays in Workspace: the
; iterable is outside that binding, and one query scope cannot split the node.
; Template substitutions, spread arguments, and `**` / `??` / `?.` operands
; are ordinary references and introduce no scope.

(program) @local.scope

(function_declaration) @local.scope

(function_expression) @local.scope

(arrow_function) @local.scope

(generator_function) @local.scope

(generator_function_declaration) @local.scope

(method_definition) @local.scope

; A class expression name is visible only inside the class. A class
; declaration name stays in the enclosing scope: the inner binding is the
; same source location, so a second scope would hide the outer binding.
(class) @local.scope

(statement_block) @local.scope

(catch_clause) @local.scope

; Definitions. Escaped identifiers are omitted: query text is the source
; spelling, which would contradict Workspace binding identity.
; Patterns capture binding edges only. Initializers and property keys stay
; references.

(variable_declarator
  name: (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

(function_declaration
  name: (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

(function_expression
  name: (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

(generator_function
  name: (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

(generator_function_declaration
  name: (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

(class_declaration
  name: (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

(class
  name: (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

(arrow_function
  parameter: (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (rest_pattern
    (identifier) @local.definition)
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (assignment_pattern
    left: (identifier) @local.definition)
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (object_pattern
    (shorthand_property_identifier_pattern) @local.definition)
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (object_pattern
    (pair_pattern
      value: (identifier) @local.definition))
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (object_pattern
    (object_assignment_pattern
      left: (shorthand_property_identifier_pattern) @local.definition))
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (object_pattern
    (rest_pattern
      (identifier) @local.definition))
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (array_pattern
    (identifier) @local.definition)
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (array_pattern
    (rest_pattern
      (identifier) @local.definition))
  (#not-match? @local.definition "\\\\"))

(formal_parameters
  (array_pattern
    (assignment_pattern
      left: (identifier) @local.definition))
  (#not-match? @local.definition "\\\\"))

(variable_declarator
  name: (object_pattern
    (shorthand_property_identifier_pattern) @local.definition)
  (#not-match? @local.definition "\\\\"))

(variable_declarator
  name: (object_pattern
    (pair_pattern
      value: (identifier) @local.definition))
  (#not-match? @local.definition "\\\\"))

(variable_declarator
  name: (object_pattern
    (pair_pattern
      value: (assignment_pattern
        left: (identifier) @local.definition)))
  (#not-match? @local.definition "\\\\"))

(variable_declarator
  name: (object_pattern
    (object_assignment_pattern
      left: (shorthand_property_identifier_pattern) @local.definition))
  (#not-match? @local.definition "\\\\"))

(variable_declarator
  name: (object_pattern
    (rest_pattern
      (identifier) @local.definition))
  (#not-match? @local.definition "\\\\"))

(variable_declarator
  name: (array_pattern
    (identifier) @local.definition)
  (#not-match? @local.definition "\\\\"))

(variable_declarator
  name: (array_pattern
    (rest_pattern
      (identifier) @local.definition))
  (#not-match? @local.definition "\\\\"))

(variable_declarator
  name: (array_pattern
    (assignment_pattern
      left: (identifier) @local.definition))
  (#not-match? @local.definition "\\\\"))

(catch_clause
  parameter: (identifier) @local.definition
  (#not-match? @local.definition "\\\\"))

; References. Shorthand patterns are definitions above, so they are not
; listed here. A bare shorthand inside an assignment pattern is still a
; reference when no definition pattern matched it.
((identifier) @local.reference
  (#not-match? @local.reference "\\\\"))

((shorthand_property_identifier_pattern) @local.reference
  (#not-match? @local.reference "\\\\"))

((shorthand_property_identifier) @local.reference
  (#not-match? @local.reference "\\\\"))
