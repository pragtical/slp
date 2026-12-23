-doc """
Erlang/OTP eunit module. Call its exports as `eunit:Function(Args)`.
""".
-module(eunit).

  -doc """
  Starts the EUnit server. Normally, you don't need to call this function; it is started automatically.
  """.
  -spec start() -> term().

  -doc """
  Stops the EUnit server. Normally, you don't need to call this function.
  """.
  -spec stop() -> term().

  -doc """
  Equivalent to test(Tests, []).
  """.
  -spec test(Tests :: term()) -> ok | {error, term()} | error.

  -doc """
  Runs a set of tests. The format of Tests is described in the section EUnit test representation of the overview.
  """.
  -spec test(Tests :: term(), Options :: [term()]) -> ok | error | {error, term()}.
