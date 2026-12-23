-doc """
Erlang/OTP compiler module. Call its exports as `cerl_trees:Function(Args)`.
""".
-module(cerl_trees).

  -doc """
  Returns the length of the longest path in the tree.
  """.
  -spec depth(Tree :: cerl()) -> non_neg_integer().

  -doc """
  Does a fold operation over the nodes of the tree.
  """.
  -spec fold(Function :: fun((cerl(), term()) -> term()), Unit :: term(), Term :: cerl()) -> term().

  -doc """
  Like variables/1, but only includes variables that are free in the tree.
  """.
  -spec free_variables(Tree :: cerl()) -> [cerl:var_name()].

  -doc """
  Retrieves the label for Tree.
  """.
  -spec get_label(Tree :: cerl()) -> top | integer().

  -doc """
  Equivalent to label(Tree, 0).
  """.
  -spec label(cerl()) -> {cerl(), integer()}.

  -doc """
  Labels each expression in the tree.
  """.
  -spec label(Tree :: cerl(), N :: integer()) -> {cerl(), integer()}.

  -doc """
  Maps a function onto the nodes of a tree.
  """.
  -spec map(Function :: fun((cerl()) -> cerl()), Tree :: cerl()) -> cerl().

  -doc """
  Does a combined map/fold operation on the nodes of the tree.
  """.
  -spec mapfold(Function :: fun((cerl(), term()) -> {cerl(), term()}), Initial :: term(), Tree :: cerl()) -> {cerl(), term()}.

  -doc """
  Does a combined map/fold operation on the nodes of the tree.
  """.
  -spec mapfold(Pre :: fun((cerl(), term()) -> {cerl(), term()} | skip), Post :: fun((cerl(), term()) -> {cerl(), term()}), Initial :: term(), Tree :: cerl()) -> {cerl(), term()}.

  -doc """
  Returns a integer variable name higher than any other integer variable name in the syntax tree.
  """.
  -spec next_free_variable_name(Tree :: cerl()) -> integer().

  -doc """
  Returns the number of nodes in Tree.
  """.
  -spec size(Tree :: cerl()) -> non_neg_integer().

  -doc """
  Returns an ordered-set list of the names of all variables in the syntax tree (including function-name variables.)
  """.
  -spec variables(Tree :: cerl()) -> [cerl:var_name()].
