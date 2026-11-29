(function_declaration
  name: (identifier) @name) @item

(function_expression
  name: (identifier) @name) @item

(generator_function_declaration
  name: (identifier) @name) @item

(generator_function
  name: (identifier) @name) @item

(method_definition
  name: (property_identifier) @name) @item

(method_definition
  name: (string) @name) @item

(class_declaration
  name: (identifier) @name) @item

(class
  name: (identifier) @name) @item

(variable_declaration
  (variable_declarator
    name: (identifier) @name)) @item
