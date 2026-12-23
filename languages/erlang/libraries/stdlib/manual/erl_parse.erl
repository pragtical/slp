-doc """
Erlang/OTP stdlib module. Call its exports as `erl_parse:Function(Args)`.
""".
-module(erl_parse).

  -doc """
  Converts the Erlang data structure Data into an abstract form of type AbsTerm. This function is the inverse of normalise/1.
  Types: `Data :: term(), AbsTerm :: abstract_expr()`.
  """.
  -spec abstract(Data) -> AbsTerm.

  -doc """
  Converts the Erlang data structure Data into an abstract form of type AbsTerm.
  Types: `Data :: term(), Options :: Location | [Option], Option :: {encoding, Encoding} | {line, Line} | {location, Location}, Encoding :: latin1 | unicode | utf8 | none | encoding_func(), Line :: erl_anno:line(), Location :: erl_anno:location(), AbsTerm :: abstract_expr()`.
  """.
  -spec abstract(Data, Options) -> AbsTerm.

  -doc """
  Assumes that Term is a term with the same structure as a erl_parse tree, but with terms, say T, where a erl_parse tree has collections of annotations.
  Types: `Term :: term()`.
  """.
  -spec anno_from_term(Term) -> erl_parse_tree() | form_info().

  -doc """
  Returns a term where each collection of annotations Anno of the nodes of the erl_parse tree Abstr is replaced by the term returned by erl_anno:to_term(Anno). The erl_parse tree is traversed in a depth-first, left-to-right fashion.
  Types: `Abstr :: erl_parse_tree() | form_info()`.
  """.
  -spec anno_to_term(Abstr) -> term().

  -doc """
  Updates an accumulator by applying Fun on each collection of annotations of the erl_parse tree Abstr.
  Types: `Fun :: fun((Anno, AccIn) -> AccOut), Anno :: erl_anno:anno(), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term(), Abstr :: erl_parse_tree() | form_info()`.
  """.
  -spec fold_anno(Fun, Acc0, Abstr) -> Acc1.

  -doc """
  Uses an ErrorDescriptor and returns a string that describes the error.
  """.
  -spec format_error(any()) -> [char() | list()].

  -doc """
  Modifies the erl_parse tree Abstr by applying Fun on each collection of annotations of the nodes of the erl_parse tree. The erl_parse tree is traversed in a depth-first, left-to-right fashion.
  Types: `Fun :: fun((Anno) -> NewAnno), Anno :: erl_anno:anno(), NewAnno :: erl_anno:anno(), Abstr :: erl_parse_tree() | form_info(), NewAbstr :: erl_parse_tree() | form_info()`.
  """.
  -spec map_anno(Fun, Abstr) -> NewAbstr.

  -doc """
  Modifies the erl_parse tree Abstr by applying Fun on each collection of annotations of the nodes of the erl_parse tree, while at the same time updating an accumulator.
  Types: `Fun :: fun((Anno, AccIn) -> {NewAnno, AccOut}), Anno :: erl_anno:anno(), NewAnno :: erl_anno:anno(), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term(), Abstr :: erl_parse_tree() | form_info(), NewAbstr :: erl_parse_tree() | form_info()`.
  """.
  -spec mapfold_anno(Fun, Acc0, Abstr) -> {NewAbstr, Acc1}.

  -doc """
  Assumes that Term is a term with the same structure as a erl_parse tree, but with locations where a erl_parse tree has collections of annotations.
  Types: `Term :: term(), Abstr :: erl_parse_tree() | form_info()`.
  """.
  -spec new_anno(Term) -> Abstr.

  -doc """
  Converts the abstract form AbsTerm of a term into a conventional Erlang data structure (that is, the term itself). This function is the inverse of abstract/1.
  Types: `AbsTerm :: abstract_expr(), Data :: term()`.
  """.
  -spec normalise(AbsTerm) -> Data.

  -doc """
  Parses Tokens as if it was a list of expressions.
  Types: `Tokens :: [token()], ExprList :: [abstract_expr()], ErrorInfo :: error_info()`.
  """.
  -spec parse_exprs(Tokens) -> {ok, ExprList} | {error, ErrorInfo}.

  -doc """
  Parses Tokens as if it was a form.
  Types: `Tokens :: [token()], AbsForm :: abstract_form(), ErrorInfo :: error_info()`.
  """.
  -spec parse_form(Tokens) -> {ok, AbsForm} | {error, ErrorInfo}.

  -doc """
  Parses Tokens as if it was a term.
  Types: `Tokens :: [token()], Term :: term(), ErrorInfo :: error_info()`.
  """.
  -spec parse_term(Tokens) -> {ok, Term} | {error, ErrorInfo}.

  -doc """
  Equivalent to tokens(AbsTerm, []).
  Types: `AbsTerm :: abstract_expr(), Tokens :: [token()]`.
  """.
  -spec tokens(AbsTerm) -> Tokens.

  -doc """
  Generates a list of tokens representing the abstract form AbsTerm of an expression. Optionally, MoreTokens is appended.
  Types: `AbsTerm :: abstract_expr(), MoreTokens :: [token()], Tokens :: [token()]`.
  """.
  -spec tokens(AbsTerm, MoreTokens) -> Tokens.
