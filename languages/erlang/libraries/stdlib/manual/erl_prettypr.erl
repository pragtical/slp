-doc """
Erlang/OTP syntax_tools module. Call its exports as `erl_prettypr:Function(Args)`.
""".
-module(erl_prettypr).

  -doc """
  Equivalent to best(Tree, []).
  """.
  -spec best(syntaxTree()) -> empty | prettypr:document().

  -doc """
  Creates a fixed "best" abstract layout for a syntax tree.
  """.
  -spec best(syntaxTree(), [term()]) -> empty | prettypr:document().

  -doc """
  Equivalent to format(Tree, []).
  """.
  -spec format(syntaxTree()) -> string().

  -doc """
  Prettyprint-formats an abstract Erlang syntax tree as text.
  """.
  -spec format(syntaxTree(), [term()]) -> string().

  -doc """
  Returns the hook function field of the prettyprinter context.
  """.
  -spec get_ctxt_hook(context()) -> hook().

  -doc """
  Returns the line widh field of the prettyprinter context.
  """.
  -spec get_ctxt_linewidth(context()) -> integer().

  -doc """
  Returns the paper widh field of the prettyprinter context.
  """.
  -spec get_ctxt_paperwidth(context()) -> integer().

  -doc """
  Returns the operator precedence field of the prettyprinter context.
  """.
  -spec get_ctxt_precedence(context()) -> integer().

  -doc """
  Returns the user data field of the prettyprinter context.
  """.
  -spec get_ctxt_user(context()) -> term().

  -doc """
  Equivalent to layout(Tree, []).
  """.
  -spec layout(syntaxTree()) -> prettypr:document().

  -doc """
  Creates an abstract document layout for a syntax tree.
  """.
  -spec layout(syntaxTree(), [term()]) -> prettypr:document().

  -doc """
  Updates the hook function field of the prettyprinter context.
  """.
  -spec set_ctxt_hook(context(), hook()) -> context().

  -doc """
  Updates the line widh field of the prettyprinter context.
  """.
  -spec set_ctxt_linewidth(context(), integer()) -> context().

  -doc """
  Updates the paper widh field of the prettyprinter context.
  """.
  -spec set_ctxt_paperwidth(context(), integer()) -> context().

  -doc """
  Updates the operator precedence field of the prettyprinter context.
  """.
  -spec set_ctxt_precedence(context(), integer()) -> context().

  -doc """
  Updates the user data field of the prettyprinter context.
  """.
  -spec set_ctxt_user(context(), term()) -> context().
