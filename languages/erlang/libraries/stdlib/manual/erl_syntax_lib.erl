-doc """
Erlang/OTP syntax_tools module. Call its exports as `erl_syntax_lib:Function(Args)`.
""".
-module(erl_syntax_lib).

  -doc """
  Returns the name of a called function.
  """.
  -spec analyze_application(syntaxTree()) -> appFunName() | arity().

  -doc """
  Analyzes an attribute node.
  """.
  -spec analyze_attribute(syntaxTree()) -> preprocessor | {atom(), term()}.

  -doc """
  Returns the list of function names declared by an export attribute.
  """.
  -spec analyze_export_attribute(syntaxTree()) -> [functionName()].

  -doc """
  Returns the file name and line number of a file attribute.
  """.
  -spec analyze_file_attribute(syntaxTree()) -> {string(), integer()}.

  -doc """
  Analyzes a "source code form" node.
  """.
  -spec analyze_form(syntaxTree()) -> {atom(), term()} | atom().

  -doc """
  Analyzes a sequence of "program forms".
  """.
  -spec analyze_forms(erl_syntax:forms()) -> [info_pair()].

  -doc """
  Returns the name and arity of a function definition.
  """.
  -spec analyze_function(syntaxTree()) -> {atom(), arity()}.

  -doc """
  Returns the function name represented by a syntax tree.
  """.
  -spec analyze_function_name(syntaxTree()) -> functionName().

  -doc """
  Returns the name of an implicit fun expression "fun F".
  """.
  -spec analyze_implicit_fun(syntaxTree()) -> functionName().

  -doc """
  Returns the module name and (if present) list of function names declared by an import attribute.
  """.
  -spec analyze_import_attribute(syntaxTree()) -> {atom(), [functionName()]} | atom().

  -doc """
  Returns the module name and possible parameters declared by a module attribute.
  """.
  -spec analyze_module_attribute(syntaxTree()) -> atom() | {atom(), [atom()]}.

  -doc """
  Returns the name and the list of fields of a record declaration attribute.
  """.
  -spec analyze_record_attribute(syntaxTree()) -> {atom(), fields()}.

  -doc """
  Returns the record name and field name/names of a record expression.
  """.
  -spec analyze_record_expr(syntaxTree()) -> {atom(), info()} | atom().

  -doc """
  Returns the label, value-expression, and type of a record field specifier.
  """.
  -spec analyze_record_field(syntaxTree()) -> field().

  -doc """
  Returns the name of a used type.
  """.
  -spec analyze_type_application(syntaxTree()) -> typeName().

  -doc """
  Returns the type name represented by a syntax tree.
  """.
  -spec analyze_type_name(syntaxTree()) -> typeName().

  -doc """
  Returns the name and value of a "wild" attribute.
  """.
  -spec analyze_wild_attribute(syntaxTree()) -> {atom(), term()}.

  -doc """
  Adds or updates annotations on nodes in a syntax tree.
  """.
  -spec annotate_bindings(syntaxTree()) -> syntaxTree().

  -doc """
  Adds or updates annotations on nodes in a syntax tree.
  """.
  -spec annotate_bindings(syntaxTree(), ordset(atom())) -> syntaxTree().

  -doc """
  Folds a function over all nodes of a syntax tree.
  """.
  -spec fold(fun((syntaxTree(), term()) -> term()), term(), syntaxTree()) -> term().

  -doc """
  Folds a function over the immediate subtrees of a syntax tree.
  """.
  -spec fold_subtrees(fun((syntaxTree(), term()) -> term()), term(), syntaxTree()) -> term().

  -doc """
  Like lists:foldl/3, but over a list of lists.
  """.
  -spec foldl_listlist(fun((term(), term()) -> term()), term(), [[term()]]) -> term().

  -doc """
  Creates a mapping from corresponding short names to full function names.
  """.
  -spec function_name_expansions([name()]) -> [{shortname(), name()}].

  -doc """
  Returns true if Tree represents an expression that never terminates normally.
  """.
  -spec is_fail_expr(syntaxTree()) -> boolean().

  -doc """
  Equivalent to limit(Tree, Depth, Text) using the text "..." as default replacement.
  """.
  -spec limit(syntaxTree(), integer()) -> syntaxTree().

  -doc """
  Limits a syntax tree to a specified depth.
  """.
  -spec limit(syntaxTree(), integer(), syntaxTree()) -> syntaxTree().

  -doc """
  Applies a function to each node of a syntax tree.
  """.
  -spec map(fun((syntaxTree()) -> syntaxTree()), syntaxTree()) -> syntaxTree().

  -doc """
  Applies a function to each immediate subtree of a syntax tree.
  """.
  -spec map_subtrees(fun((syntaxTree()) -> syntaxTree()), syntaxTree()) -> syntaxTree().

  -doc """
  Combines map and fold in a single operation.
  """.
  -spec mapfold(fun((syntaxTree(), term()) -> {syntaxTree(), term()}), term(), syntaxTree()) -> {syntaxTree(), term()}.

  -doc """
  Does a mapfold operation over the immediate subtrees of a syntax tree.
  """.
  -spec mapfold_subtrees(fun((syntaxTree(), term()) -> {syntaxTree(), term()}), term(), syntaxTree()) -> {syntaxTree(), term()}.

  -doc """
  Like lists:mapfoldl/3, but over a list of lists.
  """.
  -spec mapfoldl_listlist(fun((term(), term()) -> {term(), term()}), term(), [[term()]]) -> {[[term()]], term()}.

  -doc """
  Returns an atom which is not already in the set Used.
  """.
  -spec new_variable_name(set(atom())) -> atom().

  -doc """
  Returns a user-named atom which is not already in the set Used.
  """.
  -spec new_variable_name(fun((integer()) -> atom()), set(atom())) -> atom().

  -doc """
  Like new_variable_name/1, but generates a list of N new names.
  """.
  -spec new_variable_names(integer(), set(atom())) -> [atom()].

  -doc """
  Like new_variable_name/2, but generates a list of N new names.
  """.
  -spec new_variable_names(integer(), fun((integer()) -> atom()), set(atom())) -> [atom()].

  -doc """
  Removes all comments from all nodes of a syntax tree.
  """.
  -spec strip_comments(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to to_comment(Tree, "% ").
  """.
  -spec to_comment(syntaxTree()) -> syntaxTree().

  -doc """
  Equivalent to to_comment(Tree, Prefix, F) for a default formatting function F.
  """.
  -spec to_comment(syntaxTree(), string()) -> syntaxTree().

  -doc """
  Transforms a syntax tree into an abstract comment.
  """.
  -spec to_comment(syntaxTree(), string(), fun((syntaxTree()) -> string())) -> syntaxTree().

  -doc """
  Returns the names of variables occurring in a syntax tree.
  """.
  -spec variables(syntaxTree()) -> set(atom()).
