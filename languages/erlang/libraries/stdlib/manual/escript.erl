-doc """
Erlang/OTP stdlib module. Call its exports as `escript:Function(Args)`.
""".
-module(escript).

  -doc """
  Creates an escript from a list of sections.
  """.
  -spec create(file:filename() | binary(), [section()]) -> ok | {ok, binary()} | {error, term()}.

  -doc """
  Parses an escript and extracts its sections. This is the reverse of create/2.
  """.
  -spec extract(file:filename(), [extract_option()]) -> {ok, [section()]} | {error, term()}.

  -doc """
  Returns the name of the escript that is executed.
  """.
  -spec script_name() -> string().
