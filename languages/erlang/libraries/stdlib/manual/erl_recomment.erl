-doc """
Erlang/OTP syntax_tools module. Call its exports as `erl_recomment:Function(Args)`.
""".
-module(erl_recomment).

  -doc """
  Like recomment_forms/2, but only inserts top-level comments.
  """.
  -spec quick_recomment_forms(erl_syntax:forms(), [erl_comment_scan:comment()]) -> syntaxTree().

  -doc """
  Attaches comments to the syntax tree/trees representing a program.
  """.
  -spec recomment_forms(erl_syntax:forms(), [erl_comment_scan:comment()]) -> syntaxTree().

  -doc """
  Attaches comments to a syntax tree.
  """.
  -spec recomment_tree(syntaxTree(), [erl_comment_scan:comment()]) -> {syntaxTree(), [erl_comment_scan:comment()]}.
