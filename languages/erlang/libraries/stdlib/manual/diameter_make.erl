-doc """
Erlang/OTP diameter module. Call its exports as `diameter_make:Function(Args)`.
""".
-module(diameter_make).

  -doc """
  Compile a single dictionary file.
  Types: `File :: dict() | {path, file:name_all()}, Reason :: string()`.
  """.
  -spec codec(File, [opt()]) -> ok | {ok, list()} | {error, Reason}.

  -doc """
  Reconstitute a parsed dictionary, as returned by codec/2, without using @inherits. That is, construct an equivalent dictionary in which all AVP's are definined in the dictionary itself. The return value is also a parsed dictionary.
  """.
  -spec flatten(parsed()) -> parsed().

  -doc """
  Turns a parsed dictionary, as returned by codec/2, back into the dictionary format.
  """.
  -spec format(parsed()) -> iolist().

  -doc """
  Turn an error reason returned by codec/2 into a readable string.
  Types: `Reason :: term(), FormattedReason :: string()`.
  """.
  -spec format_error(Reason) -> FormattedReason.
