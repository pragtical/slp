-doc """
Erlang/OTP syntax_tools module. Call its exports as `erl_comment_scan:Function(Args)`.
""".
-module(erl_comment_scan).

  -doc """
  Extracts comments from an Erlang source code file.
  """.
  -spec file(file:filename()) -> [comment()].

  -doc """
  join_lines(CommentLines) ->
  """.
  -spec join_lines([commentLine()]) -> [comment()].

  -doc """
  Extracts individual comment lines from a source code string.
  """.
  -spec scan_lines(string()) -> [commentLine()].

  -doc """
  Extracts comments from a string containing Erlang source code.
  """.
  -spec string(string()) -> [comment()].
