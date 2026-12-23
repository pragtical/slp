-doc """
Erlang/OTP compiler module. Call its exports as `cerl_clauses:Function(Args)`.
""".
-module(cerl_clauses).

  -doc """
  Returns true if any of the abstract clauses in the list is a catch-all, otherwise false.
  """.
  -spec any_catchall(Clauses :: [cerl()]) -> boolean().

  -doc """
  Tries to reduce a guard expression to a single constant value, if possible.
  """.
  -spec eval_guard(Expr :: cerl()) -> none | {value, term()}.

  -doc """
  Returns true if an abstract clause is a catch-all, otherwise false.
  """.
  -spec is_catchall(Clause :: cerl:c_clause()) -> boolean().

  -doc """
  Matches a pattern against an expression.
  """.
  -spec match(Pattern :: cerl(), Expr :: expr()) -> match_ret().

  -doc """
  Like match/2, but matching a sequence of patterns against a sequence of expressions.
  """.
  -spec match_list(Patterns :: [cerl()], Exprs :: [expr()]) -> match_ret().

  -doc """
  Equivalent to reduce(Cs, []).
  """.
  -spec reduce([cerl:c_clause()]) -> {true, {cerl:c_clause(), bindings()}} | {false, [cerl:c_clause()]}.

  -doc """
  Selects a single clause, if possible, or otherwise reduces the list of selectable clauses.
  """.
  -spec reduce(Clauses :: [cerl:c_clause()], Exprs :: [expr()]) -> {true, {cerl:c_clause(), bindings()}} | {false, [cerl:c_clause()]}.
