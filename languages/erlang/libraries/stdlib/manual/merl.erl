-doc """
Erlang/OTP syntax_tools module. Call its exports as `merl:Function(Args)`.
""".
-module(merl).

  -doc """
  Alpha converts a pattern (renames variables).
  """.
  -spec alpha(pattern_or_patterns(), [{id(), id()}]) -> template_or_templates().

  -doc """
  Equivalent to compile(Code, []).
  """.
  -spec compile(tree_or_trees()) -> compile:comp_ret().

  -doc """
  Compile a syntax tree or list of syntax trees representing a module into a binary BEAM object.
  """.
  -spec compile(tree_or_trees(), [compile:option()]) -> compile:comp_ret().

  -doc """
  Equivalent to compile_and_load(Code, []).
  """.
  -spec compile_and_load(tree_or_trees()) -> {ok, binary()} | error | {error, Errors :: list(), Warnings :: list()}.

  -doc """
  Compile a syntax tree or list of syntax trees representing a module and load the resulting module into memory.
  """.
  -spec compile_and_load(tree_or_trees(), [compile:option()]) -> {ok, binary()} | error | {error, Errors :: list(), Warnings :: list()}.

  -doc """
  Match a pattern against a syntax tree (or patterns against syntax trees) returning an environment mapping variable names to subtrees; the environment is always sorted on keys.
  """.
  -spec match(pattern_or_patterns(), tree_or_trees()) -> {ok, env()} | error.

  -doc """
  Turn a template into a syntax tree representing the template.
  """.
  -spec meta_template(template_or_templates()) -> tree_or_trees().

  -doc """
  Pretty-print a syntax tree or template to the standard output.
  """.
  -spec print(tree_or_trees()) -> ok.

  -doc """
  Equivalent to qquote(1, Text, Env).
  """.
  -spec qquote(Text :: text(), Env :: env()) -> tree_or_trees().

  -doc """
  Parse text and substitute meta-variables.
  """.
  -spec qquote(StartPos :: location(), Text :: text(), Env :: env()) -> tree_or_trees().

  -doc """
  Equivalent to quote(1, Text).
  """.
  -spec quote(Text :: text()) -> tree_or_trees().

  -doc """
  Parse text.
  """.
  -spec quote(StartPos :: location(), Text :: text()) -> tree_or_trees().

  -doc """
  Print the structure of a syntax tree or template to the standard output.
  """.
  -spec show(tree_or_trees()) -> ok.

  -doc """
  Substitute metavariables in a pattern or list of patterns, yielding a syntax tree or list of trees as result.
  """.
  -spec subst(pattern_or_patterns(), env()) -> tree_or_trees().

  -doc """
  Match against one or more clauses with patterns and optional guards.
  """.
  -spec switch(tree_or_trees(), [switch_clause()]) -> any().

  -doc """
  Turn a syntax tree or list of trees into a template or templates.
  """.
  -spec template(pattern_or_patterns()) -> template_or_templates().

  -doc """
  Return an ordered list of the metavariables in the template.
  """.
  -spec template_vars(template_or_templates()) -> [id()].

  -doc """
  Create a syntax tree for a constant term.
  """.
  -spec term(term()) -> tree().

  -doc """
  Revert a template to a normal syntax tree.
  """.
  -spec tree(template_or_templates()) -> tree_or_trees().

  -doc """
  Like subst/2, but does not convert the result from a template back to a tree.
  """.
  -spec tsubst(pattern_or_patterns(), env()) -> template_or_templates().

  -doc """
  Create a variable.
  """.
  -spec var(atom()) -> tree().
