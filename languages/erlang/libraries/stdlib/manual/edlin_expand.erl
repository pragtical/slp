-doc """
Erlang/OTP stdlib module. Call its exports as `edlin_expand:Function(Args)`.
""".
-module(edlin_expand).

  -doc """
  Equivalent to expand/2.
  Types: `Bef0 :: string(), Res :: yes | no, Completion :: string(), Matches :: [Element] | [Section], Element :: {string(), [ElementOption]}, ElementOption :: {ending, string()}, Section :: #{title := string(), elems := Matches, options := SectionOption}, SectionOption :: {highlight_all} | {highlight, string()} | {highlight_param, integer()} | {hide, title} | {hide, result} | {separator, string()}`.
  """.
  -spec expand(Bef0) -> {Res, Completion, Matches}.

  -doc """
  The standard expansion function is able to expand strings to valid erlang terms. This includes module names:
  Types: `Bef0 :: string(), Opts :: [Option], Option :: {legacy_output, boolean()}, Res :: yes | no, Completion :: string(), Matches :: [Element] | [Section], Element :: {string(), [ElementOption]}, ElementOption :: {ending, string()}, Section :: #{title := string(), elems := Matches, options := SectionOption}, SectionOption :: {highlight_all} | {highlight, string()} | {highlight_param, integer()} | {hide, title} | {hide, result} | {separator, string()}`.
  """.
  -spec expand(Bef0, Opts) -> {Res, Completion, Matches}.
