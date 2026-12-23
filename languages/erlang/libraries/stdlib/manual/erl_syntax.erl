-doc """
Erlang/OTP syntax_tools module. Call its exports as `erl_syntax:Function(Args)`.
""".
-module(erl_syntax).

  -doc """
  Returns the syntax tree corresponding to an Erlang term.
  """.
  -spec abstract(term()) -> syntaxTree().

  -doc """
  Appends the term Annotation to the list of user annotations of Node.
  """.
  -spec add_ann(term(), syntaxTree()) -> syntaxTree().

  -doc """
  Appends Comments to the post-comments of Node.
  """.
  -spec add_postcomments([syntaxTree()], syntaxTree()) -> syntaxTree().

  -doc """
  Appends Comments to the pre-comments of Node.
  """.
  -spec add_precomments([syntaxTree()], syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract annotated type expression.
  """.
  -spec annotated_type(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the type subtrees of an annotated_type node.
  """.
  -spec annotated_type_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the name subtree of an annotated_type node.
  """.
  -spec annotated_type_name(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract function application expression.
  """.
  -spec application(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract function application expression.
  """.
  -spec application(none | syntaxTree(), syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of argument subtrees of an application node.
  """.
  -spec application_arguments(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the operator subtree of an application node.
  """.
  -spec application_operator(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract arity qualifier.
  """.
  -spec arity_qualifier(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the argument (the arity) subtree of an arity_qualifier node.
  """.
  -spec arity_qualifier_argument(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of an arity_qualifier node.
  """.
  -spec arity_qualifier_body(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract atom literal.
  """.
  -spec atom(atom() | string()) -> syntaxTree().

  -doc """
  Returns the literal string represented by an atom node.
  """.
  -spec atom_literal(syntaxTree()) -> string().

  -doc """
  Returns the literal string represented by an atom node.
  """.
  -spec atom_literal(syntaxTree(), utf8 | unicode | latin1) -> string().

  -doc """
  Returns the printname of an atom node.
  """.
  -spec atom_name(syntaxTree()) -> string().

  -doc """
  Returns the value represented by an atom node.
  """.
  -spec atom_value(syntaxTree()) -> atom().

  -doc """
  Equivalent to attribute(Name, none).
  """.
  -spec attribute(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract program attribute.
  """.
  -spec attribute(syntaxTree(), none | [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of argument subtrees of an attribute node, if any.
  """.
  -spec attribute_arguments(syntaxTree()) -> none | [syntaxTree()].

  -doc """
  Returns the name subtree of an attribute node.
  """.
  -spec attribute_name(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract binary-object template.
  """.
  -spec binary([syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract binary comprehension.
  """.
  -spec binary_comp(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of body subtrees of a binary_comp node.
  """.
  -spec binary_comp_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the template subtree of a binary_comp node.
  """.
  -spec binary_comp_template(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to binary_field(Body, []).
  """.
  -spec binary_field(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract binary template field.
  """.
  -spec binary_field(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract binary template field.
  """.
  -spec binary_field(syntaxTree(), none | syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the body subtree of a binary_field.
  """.
  -spec binary_field_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the size specifier subtree of a binary_field node, if any.
  """.
  -spec binary_field_size(syntaxTree()) -> none | syntaxTree().

  -doc """
  Returns the list of type-specifier subtrees of a binary_field node.
  """.
  -spec binary_field_types(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the list of field subtrees of a binary node.
  """.
  -spec binary_fields(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract binary_generator.
  """.
  -spec binary_generator(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a generator node.
  """.
  -spec binary_generator_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the pattern subtree of a generator node.
  """.
  -spec binary_generator_pattern(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract bitstring type.
  """.
  -spec bitstring_type(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the number of start bits, M, of a bitstring_type node.
  """.
  -spec bitstring_type_m(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the segment size, N, of a bitstring_type node.
  """.
  -spec bitstring_type_n(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract block expression.
  """.
  -spec block_expr([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of body subtrees of a block_expr node.
  """.
  -spec block_expr_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract case-expression.
  """.
  -spec case_expr(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the argument subtree of a case_expr node.
  """.
  -spec case_expr_argument(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the list of clause subtrees of a case_expr node.
  """.
  -spec case_expr_clauses(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract catch-expression.
  """.
  -spec catch_expr(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a catch_expr node.
  """.
  -spec catch_expr_body(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract character literal.
  """.
  -spec char(char()) -> syntaxTree().

  -doc """
  Returns the literal string represented by a char node.
  """.
  -spec char_literal(syntaxTree()) -> nonempty_string().

  -doc """
  Returns the literal string represented by a char node.
  """.
  -spec char_literal(syntaxTree(), encoding()) -> nonempty_string().

  -doc """
  Returns the value represented by a char node.
  """.
  -spec char_value(syntaxTree()) -> char().

  -doc """
  Creates an abstract class qualifier.
  """.
  -spec class_qualifier(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract class qualifier.
  """.
  -spec class_qualifier(syntaxTree(), syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the argument (the class) subtree of a class_qualifier node.
  """.
  -spec class_qualifier_argument(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a class_qualifier node.
  """.
  -spec class_qualifier_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the stacktrace subtree of a class_qualifier node.
  """.
  -spec class_qualifier_stacktrace(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to clause([], Guard, Body).
  """.
  -spec clause(guard(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract clause.
  """.
  -spec clause([syntaxTree()], guard(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Return the list of body subtrees of a clause node.
  """.
  -spec clause_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the guard subtree of a clause node, if any.
  """.
  -spec clause_guard(syntaxTree()) -> none | syntaxTree().

  -doc """
  Returns the list of pattern subtrees of a clause node.
  """.
  -spec clause_patterns(syntaxTree()) -> [syntaxTree()].

  -doc """
  Equivalent to comment(none, Strings).
  """.
  -spec comment([string()]) -> syntaxTree().

  -doc """
  Creates an abstract comment with the given padding and text.
  """.
  -spec comment(padding(), [string()]) -> syntaxTree().

  -doc """
  Returns the amount of padding before the comment, or none.
  """.
  -spec comment_padding(syntaxTree()) -> padding().

  -doc """
  Returns the lines of text of the abstract comment.
  """.
  -spec comment_text(syntaxTree()) -> [string()].

  -doc """
  Yields the most compact form for an abstract list skeleton.
  """.
  -spec compact_list(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the Erlang term represented by a syntax tree.
  """.
  -spec concrete(syntaxTree()) -> term().

  -doc """
  Creates an abstract conjunction.
  """.
  -spec conjunction([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of body subtrees of a conjunction node.
  """.
  -spec conjunction_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  "Optimizing" list skeleton cons operation.
  """.
  -spec cons(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract constrained function type.
  """.
  -spec constrained_function_type(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the function constraint subtree of a constrained_function_type node.
  """.
  -spec constrained_function_type_argument(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the function type subtree of a constrained_function_type node.
  """.
  -spec constrained_function_type_body(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract (subtype) constraint.
  """.
  -spec constraint(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the name subtree of a constraint node.
  """.
  -spec constraint_argument(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the type subtree of a constraint node.
  """.
  -spec constraint_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  Copies the list of user annotations from Source to Target.
  """.
  -spec copy_ann(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Copies the attributes from Source to Target.
  """.
  -spec copy_attrs(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Copies the pre- and postcomments from Source to Target.
  """.
  -spec copy_comments(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Copies the annotation from Source to Target.
  """.
  -spec copy_pos(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  For special purposes only. Returns the associated data of a syntax tree node.
  """.
  -spec data(syntaxTree()) -> term().

  -doc """
  Creates an abstract disjunction.
  """.
  -spec disjunction([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of body subtrees of a disjunction node.
  """.
  -spec disjunction_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract else-expression.
  """.
  -spec else_expr([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of clause subtrees of an else_expr node.
  """.
  -spec else_expr_clauses(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract end-of-file marker.
  """.
  -spec eof_marker() -> syntaxTree().

  -doc """
  Creates an abstract error marker.
  """.
  -spec error_marker(term()) -> syntaxTree().

  -doc """
  Returns the ErrorInfo structure of an error_marker node.
  """.
  -spec error_marker_info(syntaxTree()) -> term().

  -doc """
  Flattens sublists of a form_list node.
  """.
  -spec flatten_form_list(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract floating-point literal.
  """.
  -spec float(float()) -> syntaxTree().

  -doc """
  Returns the numeral string represented by a float node.
  """.
  -spec float_literal(syntaxTree()) -> string().

  -doc """
  Returns the value represented by a float node.
  """.
  -spec float_value(syntaxTree()) -> float().

  -doc """
  Creates an abstract sequence of "source code forms".
  """.
  -spec form_list([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of subnodes of a form_list node.
  """.
  -spec form_list_elements(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract fun-expression.
  """.
  -spec fun_expr([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the arity of a fun_expr node.
  """.
  -spec fun_expr_arity(syntaxTree()) -> arity().

  -doc """
  Returns the list of clause subtrees of a fun_expr node.
  """.
  -spec fun_expr_clauses(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract fun of any type.
  """.
  -spec fun_type() -> syntaxTree().

  -doc """
  Creates an abstract function definition.
  """.
  -spec function(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the arity of a function node.
  """.
  -spec function_arity(syntaxTree()) -> arity().

  -doc """
  Returns the list of clause subtrees of a function node.
  """.
  -spec function_clauses(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the name subtree of a function node.
  """.
  -spec function_name(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to function_type(any_arity, Type).
  """.
  -spec function_type(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract function type.
  """.
  -spec function_type(any_arity | [syntaxTree()], syntaxTree()) -> syntaxTree().

  -doc """
  Returns the argument types subtrees of a function_type node.
  """.
  -spec function_type_arguments(syntaxTree()) -> any_arity | [syntaxTree()].

  -doc """
  Returns the return type subtrees of a function_type node.
  """.
  -spec function_type_return(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract list generator.
  """.
  -spec generator(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a generator node.
  """.
  -spec generator_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the pattern subtree of a generator node.
  """.
  -spec generator_pattern(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the list of user annotations associated with a syntax tree.
  """.
  -spec get_ann(syntaxTree()) -> [term()].

  -doc """
  Returns a representation of the attributes associated with a syntax tree node.
  """.
  -spec get_attrs(syntaxTree()) -> syntaxTreeAttributes().

  -doc """
  Returns the annotation (see //stdlib/erl_anno) associated with Node.
  """.
  -spec get_pos(syntaxTree()) -> annotation_or_location().

  -doc """
  Returns the associated post-comments of a node.
  """.
  -spec get_postcomments(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the associated pre-comments of a node.
  """.
  -spec get_precomments(syntaxTree()) -> [syntaxTree()].

  -doc """
  Yields false if the node has no associated comments, and true otherwise.
  """.
  -spec has_comments(syntaxTree()) -> boolean().

  -doc """
  Creates an abstract if-expression.
  """.
  -spec if_expr([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of clause subtrees of an if_expr node.
  """.
  -spec if_expr_clauses(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract "implicit fun" expression.
  """.
  -spec implicit_fun(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract "implicit fun" expression.
  """.
  -spec implicit_fun(syntaxTree(), none | syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract module-qualified "implicit fun" expression.
  """.
  -spec implicit_fun(none | syntaxTree(), syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the name subtree of an implicit_fun node.
  """.
  -spec implicit_fun_name(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract infix operator expression.
  """.
  -spec infix_expr(syntaxTree(), syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the left argument subtree of an infix_expr node.
  """.
  -spec infix_expr_left(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the operator subtree of an infix_expr node.
  """.
  -spec infix_expr_operator(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the right argument subtree of an infix_expr node.
  """.
  -spec infix_expr_right(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract integer literal.
  """.
  -spec integer(integer()) -> syntaxTree().

  -doc """
  Returns the numeral string represented by an integer node.
  """.
  -spec integer_literal(syntaxTree()) -> string().

  -doc """
  Creates an abstract range type.
  """.
  -spec integer_range_type(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the high limit of an integer_range_type node.
  """.
  -spec integer_range_type_high(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the low limit of an integer_range_type node.
  """.
  -spec integer_range_type_low(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the value represented by an integer node.
  """.
  -spec integer_value(syntaxTree()) -> integer().

  -doc """
  Returns true if Node has type atom and represents Value, otherwise false.
  """.
  -spec is_atom(syntaxTree(), atom()) -> boolean().

  -doc """
  Returns true if Node has type char and represents Value, otherwise false.
  """.
  -spec is_char(syntaxTree(), char()) -> boolean().

  -doc """
  Returns true if Node is a syntax tree representing a so-called "source code form", otherwise false.
  """.
  -spec is_form(syntaxTree()) -> boolean().

  -doc """
  Returns true if Node has type integer and represents Value, otherwise false.
  """.
  -spec is_integer(syntaxTree(), integer()) -> boolean().

  -doc """
  Returns true if Node is a leaf node, otherwise false.
  """.
  -spec is_leaf(syntaxTree()) -> boolean().

  -doc """
  Returns true if Node has type list or nil, otherwise false.
  """.
  -spec is_list_skeleton(syntaxTree()) -> boolean().

  -doc """
  Returns true if Node represents a literal term, otherwise false.
  """.
  -spec is_literal(syntaxTree()) -> boolean().

  -doc """
  Returns true if Node represents a proper list, and false otherwise.
  """.
  -spec is_proper_list(syntaxTree()) -> boolean().

  -doc """
  Returns true if Node has type string and represents Value, otherwise false.
  """.
  -spec is_string(syntaxTree(), string()) -> boolean().

  -doc """
  For special purposes only. Returns true if Tree is an abstract syntax tree and false otherwise.
  """.
  -spec is_tree(syntaxTree()) -> boolean().

  -doc """
  Appends the comments of Source to the current comments of Target.
  """.
  -spec join_comments(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to list(List, none).
  """.
  -spec list([syntaxTree()]) -> syntaxTree().

  -doc """
  Constructs an abstract list skeleton.
  """.
  -spec list([syntaxTree()], none | syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract list comprehension.
  """.
  -spec list_comp(syntaxTree() | [syntaxTree()], [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of body subtrees of a list_comp node.
  """.
  -spec list_comp_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the template subtree of a list_comp node.
  """.
  -spec list_comp_template(syntaxTree()) -> syntaxTree() | [syntaxTree()].

  -doc """
  Returns the list of element subtrees of a list skeleton.
  """.
  -spec list_elements(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the head element subtree of a list node.
  """.
  -spec list_head(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the number of element subtrees of a list skeleton.
  """.
  -spec list_length(syntaxTree()) -> non_neg_integer().

  -doc """
  Returns the prefix element subtrees of a list node.
  """.
  -spec list_prefix(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the suffix subtree of a list node, if one exists.
  """.
  -spec list_suffix(syntaxTree()) -> none | syntaxTree().

  -doc """
  Returns the tail of a list node.
  """.
  -spec list_tail(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to macro(Name, none).
  """.
  -spec macro(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract macro application.
  """.
  -spec macro(syntaxTree(), none | [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of argument subtrees of a macro node, if any.
  """.
  -spec macro_arguments(syntaxTree()) -> none | [syntaxTree()].

  -doc """
  Returns the name subtree of a macro node.
  """.
  -spec macro_name(syntaxTree()) -> syntaxTree().

  -doc """
  Creates a syntax tree with the given type and subtrees.
  """.
  -spec make_tree(atom(), [[syntaxTree()]]) -> syntaxTree().

  -doc """
  Creates an abstract map comprehension.
  """.
  -spec map_comp(syntaxTree() | [syntaxTree()], [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of body subtrees of a map_comp node.
  """.
  -spec map_comp_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the template subtree of a map_comp node.
  """.
  -spec map_comp_template(syntaxTree()) -> syntaxTree() | [syntaxTree()].

  -doc """
  Equivalent to map_expr(none, Fields).
  """.
  -spec map_expr([syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract map expression.
  """.
  -spec map_expr(none | syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the argument subtree of a map_expr node, if any.
  """.
  -spec map_expr_argument(syntaxTree()) -> none | syntaxTree().

  -doc """
  Returns the list of field subtrees of a map_expr node.
  """.
  -spec map_expr_fields(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract map assoc field.
  """.
  -spec map_field_assoc(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the name subtree of a map_field_assoc node.
  """.
  -spec map_field_assoc_name(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the value subtree of a map_field_assoc node.
  """.
  -spec map_field_assoc_value(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract map exact field.
  """.
  -spec map_field_exact(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the name subtree of a map_field_exact node.
  """.
  -spec map_field_exact_name(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the value subtree of a map_field_exact node.
  """.
  -spec map_field_exact_value(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract map_generator.
  """.
  -spec map_generator(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a map_generator node.
  """.
  -spec map_generator_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the pattern subtree of a map_generator node.
  """.
  -spec map_generator_pattern(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to map_type(any_size).
  """.
  -spec map_type() -> syntaxTree().

  -doc """
  Creates an abstract type map.
  """.
  -spec map_type(any_size | [syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract map type assoc field.
  """.
  -spec map_type_assoc(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the name subtree of a map_type_assoc node.
  """.
  -spec map_type_assoc_name(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the value subtree of a map_type_assoc node.
  """.
  -spec map_type_assoc_value(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract map type exact field.
  """.
  -spec map_type_exact(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the name subtree of a map_type_exact node.
  """.
  -spec map_type_exact_name(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the value subtree of a map_type_exact node.
  """.
  -spec map_type_exact_value(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the list of field subtrees of a map_type node.
  """.
  -spec map_type_fields(syntaxTree()) -> any_size | [syntaxTree()].

  -doc """
  Creates an abstract match-expression.
  """.
  -spec match_expr(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a match_expr node.
  """.
  -spec match_expr_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the pattern subtree of a match_expr node.
  """.
  -spec match_expr_pattern(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to maybe_expr(Body, none).
  """.
  -spec maybe_expr([syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract maybe-expression.
  """.
  -spec maybe_expr([syntaxTree()], none | syntaxTree()) -> syntaxTree().

  -doc """
  Returns the list of body subtrees of a maybe_expr node.
  """.
  -spec maybe_expr_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the else subtree of a maybe_expr node.
  """.
  -spec maybe_expr_else(syntaxTree()) -> none | syntaxTree().

  -doc """
  Creates an abstract maybe-expression, as used in maybe blocks.
  """.
  -spec maybe_match_expr(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a maybe_expr node.
  """.
  -spec maybe_match_expr_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the pattern subtree of a maybe_expr node.
  """.
  -spec maybe_match_expr_pattern(syntaxTree()) -> syntaxTree().

  -doc """
  Creates a meta-representation of a syntax tree.
  """.
  -spec meta(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract module qualifier.
  """.
  -spec module_qualifier(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the argument (the module) subtree of a module_qualifier node.
  """.
  -spec module_qualifier_argument(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a module_qualifier node.
  """.
  -spec module_qualifier_body(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract named fun-expression.
  """.
  -spec named_fun_expr(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the arity of a named_fun_expr node.
  """.
  -spec named_fun_expr_arity(syntaxTree()) -> arity().

  -doc """
  Returns the list of clause subtrees of a named_fun_expr node.
  """.
  -spec named_fun_expr_clauses(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the name subtree of a named_fun_expr node.
  """.
  -spec named_fun_expr_name(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract empty list.
  """.
  -spec nil() -> syntaxTree().

  -doc """
  Expands an abstract list skeleton to its most explicit form.
  """.
  -spec normalize_list(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract operator.
  """.
  -spec operator(atom() | string()) -> syntaxTree().

  -doc """
  Returns the literal string represented by an operator node.
  """.
  -spec operator_literal(syntaxTree()) -> string().

  -doc """
  Returns the name of an operator node.
  """.
  -spec operator_name(syntaxTree()) -> atom().

  -doc """
  Creates an abstract parenthesised expression.
  """.
  -spec parentheses(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a parentheses node.
  """.
  -spec parentheses_body(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract prefix operator expression.
  """.
  -spec prefix_expr(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the argument subtree of a prefix_expr node.
  """.
  -spec prefix_expr_argument(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the operator subtree of a prefix_expr node.
  """.
  -spec prefix_expr_operator(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to receive_expr(Clauses, none, []).
  """.
  -spec receive_expr([syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract receive-expression.
  """.
  -spec receive_expr([syntaxTree()], none | syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of action body subtrees of a receive_expr node.
  """.
  -spec receive_expr_action(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the list of clause subtrees of a receive_expr node.
  """.
  -spec receive_expr_clauses(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the timeout subtree of a receive_expr node, if any.
  """.
  -spec receive_expr_timeout(syntaxTree()) -> none | syntaxTree().

  -doc """
  Creates an abstract record field access expression.
  """.
  -spec record_access(syntaxTree(), syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the argument subtree of a record_access node.
  """.
  -spec record_access_argument(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the field subtree of a record_access node.
  """.
  -spec record_access_field(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the type subtree of a record_access node.
  """.
  -spec record_access_type(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to record_expr(none, Type, Fields).
  """.
  -spec record_expr(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract record expression.
  """.
  -spec record_expr(none | syntaxTree(), syntaxTree() | [syntaxTree()], [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the argument subtree of a record_expr node, if any.
  """.
  -spec record_expr_argument(syntaxTree()) -> none | syntaxTree().

  -doc """
  Returns the list of field subtrees of a record_expr node.
  """.
  -spec record_expr_fields(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the type subtree of a record_expr node.
  """.
  -spec record_expr_type(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to record_field(Name, none).
  """.
  -spec record_field(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract record field specification.
  """.
  -spec record_field(syntaxTree(), none | syntaxTree()) -> syntaxTree().

  -doc """
  Returns the name subtree of a record_field node.
  """.
  -spec record_field_name(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the value subtree of a record_field node, if any.
  """.
  -spec record_field_value(syntaxTree()) -> none | syntaxTree().

  -doc """
  Creates an abstract record field index expression. The result represents "#Type.Field".
  """.
  -spec record_index_expr(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the field subtree of a record_index_expr node.
  """.
  -spec record_index_expr_field(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the type subtree of a record_index_expr node.
  """.
  -spec record_index_expr_type(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract record type.
  """.
  -spec record_type(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract record type field.
  """.
  -spec record_type_field(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the name subtree of a record_type_field node.
  """.
  -spec record_type_field_name(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the type subtree of a record_type_field node.
  """.
  -spec record_type_field_type(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the fields subtree of a record_type node.
  """.
  -spec record_type_fields(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the name subtree of a record_type node.
  """.
  -spec record_type_name(syntaxTree()) -> syntaxTree().

  -doc """
  Clears the associated comments of Node.
  """.
  -spec remove_comments(syntaxTree()) -> syntaxTree().

  -doc """
  Returns an erl_parse-compatible representation of a syntax tree, if possible.
  """.
  -spec revert(syntaxTree()) -> syntaxTree().

  -doc """
  Reverts a sequence of Erlang source code forms.
  """.
  -spec revert_forms(forms()) -> [erl_parse()].

  -doc """
  Sets the list of user annotations of Node to Annotations.
  """.
  -spec set_ann(syntaxTree(), [term()]) -> syntaxTree().

  -doc """
  Sets the attributes of Node to Attributes.
  """.
  -spec set_attrs(syntaxTree(), syntaxTreeAttributes()) -> syntaxTree().

  -doc """
  Sets the position information of Node to Pos.
  """.
  -spec set_pos(syntaxTree(), annotation_or_location()) -> syntaxTree().

  -doc """
  Sets the post-comments of Node to Comments.
  """.
  -spec set_postcomments(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Sets the pre-comments of Node to Comments.
  """.
  -spec set_precomments(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract size qualifier.
  """.
  -spec size_qualifier(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the argument subtree (the size) of a size_qualifier node.
  """.
  -spec size_qualifier_argument(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a size_qualifier node.
  """.
  -spec size_qualifier_body(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract strict binary_generator.
  """.
  -spec strict_binary_generator(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a generator node.
  """.
  -spec strict_binary_generator_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the pattern subtree of a generator node.
  """.
  -spec strict_binary_generator_pattern(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract strict list generator.
  """.
  -spec strict_generator(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a generator node.
  """.
  -spec strict_generator_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the pattern subtree of a generator node.
  """.
  -spec strict_generator_pattern(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract strict map_generator. The result represents "*Pattern*<- *Body*".
  """.
  -spec strict_map_generator(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the body subtree of a generator node.
  """.
  -spec strict_map_generator_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the pattern subtree of a generator node.
  """.
  -spec strict_map_generator_pattern(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract string literal.
  """.
  -spec string(string()) -> syntaxTree().

  -doc """
  Returns the literal string represented by a string node.
  """.
  -spec string_literal(syntaxTree()) -> nonempty_string().

  -doc """
  Returns the literal string represented by a string node.
  """.
  -spec string_literal(syntaxTree(), encoding()) -> nonempty_string().

  -doc """
  Returns the value represented by a string node.
  """.
  -spec string_value(syntaxTree()) -> string().

  -doc """
  Returns the grouped list of all subtrees of a syntax tree.
  """.
  -spec subtrees(syntaxTree()) -> [[syntaxTree()]].

  -doc """
  Creates an abstract piece of source code text.
  """.
  -spec text(string()) -> syntaxTree().

  -doc """
  Returns the character sequence represented by a text node.
  """.
  -spec text_string(syntaxTree()) -> string().

  -doc """
  Equivalent to tree(Type, []).
  """.
  -spec tree(atom()) -> tree().

  -doc """
  For special purposes only. Creates an abstract syntax tree node with type tag Type and associated data Data.
  """.
  -spec tree(atom(), term()) -> tree().

  -doc """
  Equivalent to try_expr(Body, [], [], After).
  """.
  -spec try_after_expr([syntaxTree()], [syntaxTree()]) -> syntaxTree().

  -doc """
  Equivalent to try_expr(Body, [], Handlers).
  """.
  -spec try_expr([syntaxTree()], [syntaxTree()]) -> syntaxTree().

  -doc """
  Equivalent to try_expr(Body, Clauses, Handlers, []).
  """.
  -spec try_expr([syntaxTree()], [syntaxTree()], [syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract try-expression.
  """.
  -spec try_expr([syntaxTree()], [syntaxTree()], [syntaxTree()], [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of "after" subtrees of a try_expr node.
  """.
  -spec try_expr_after(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the list of body subtrees of a try_expr node.
  """.
  -spec try_expr_body(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the list of case-clause subtrees of a try_expr node. If Node represents "try Body catch H1; ...; Hn end", the result is the empty list.
  """.
  -spec try_expr_clauses(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the list of handler-clause subtrees of a try_expr node.
  """.
  -spec try_expr_handlers(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract tuple.
  """.
  -spec tuple([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of element subtrees of a tuple node.
  """.
  -spec tuple_elements(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the number of elements of a tuple node.
  """.
  -spec tuple_size(syntaxTree()) -> non_neg_integer().

  -doc """
  Equivalent to tuple_type(any_size).
  """.
  -spec tuple_type() -> syntaxTree().

  -doc """
  Creates an abstract type tuple.
  """.
  -spec tuple_type(any_size | [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of type element subtrees of a tuple_type node.
  """.
  -spec tuple_type_elements(syntaxTree()) -> any_size | [syntaxTree()].

  -doc """
  Returns the type tag of Node.
  """.
  -spec type(syntaxTree()) -> atom().

  -doc """
  Creates an abstract type application expression.
  """.
  -spec type_application(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Creates an abstract type application expression.
  """.
  -spec type_application(none | syntaxTree(), syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the arguments subtrees of a type_application node.
  """.
  -spec type_application_arguments(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the type name subtree of a type_application node.
  """.
  -spec type_application_name(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract type union.
  """.
  -spec type_union([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the list of type subtrees of a type_union node.
  """.
  -spec type_union_types(syntaxTree()) -> [syntaxTree()].

  -doc """
  Creates an abstract typed record field specification.
  """.
  -spec typed_record_field(syntaxTree(), syntaxTree()) -> syntaxTree().

  -doc """
  Returns the field subtree of a typed_record_field node.
  """.
  -spec typed_record_field_body(syntaxTree()) -> syntaxTree().

  -doc """
  Returns the type subtree of a typed_record_field node.
  """.
  -spec typed_record_field_type(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract universal pattern ("_").
  """.
  -spec underscore() -> syntaxTree().

  -doc """
  Creates a syntax tree with the same type and attributes as the given tree.
  """.
  -spec update_tree(syntaxTree(), [[syntaxTree()]]) -> syntaxTree().

  -doc """
  Creates an abstract user type.
  """.
  -spec user_type_application(syntaxTree(), [syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the arguments subtrees of a user_type_application node.
  """.
  -spec user_type_application_arguments(syntaxTree()) -> [syntaxTree()].

  -doc """
  Returns the type name subtree of a user_type_application node.
  """.
  -spec user_type_application_name(syntaxTree()) -> syntaxTree().

  -doc """
  Creates an abstract variable with the given name.
  """.
  -spec variable(atom() | string()) -> syntaxTree().

  -doc """
  Returns the name of a variable node as a string.
  """.
  -spec variable_literal(syntaxTree()) -> string().

  -doc """
  Returns the name of a variable node as an atom.
  """.
  -spec variable_name(syntaxTree()) -> atom().

  -doc """
  Creates an abstract warning marker.
  """.
  -spec warning_marker(term()) -> syntaxTree().

  -doc """
  Returns the ErrorInfo structure of a warning_marker node.
  """.
  -spec warning_marker_info(syntaxTree()) -> term().

  -doc """
  Creates an abstract zip_generator.
  """.
  -spec zip_generator([syntaxTree()]) -> syntaxTree().

  -doc """
  Returns the body subtree of a zip_generator node.
  """.
  -spec zip_generator_body(syntaxTree()) -> syntaxTree().
