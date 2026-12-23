-doc """
Erlang/OTP common_test module. Call its exports as `ct_testspec:Function(Args)`.
""".
-module(ct_testspec).

  -doc """
  Parse the given test specification files and return the tests to run and skip.
  Types: `Specs :: [string()] | [[string()]], Tests :: {Node, Run, Skip}, Node :: atom(), Run :: {Dir, Suites, Cases}, Skip :: {Dir, Suites, Comment} | {Dir, Suites, Cases, Comment}, Dir :: string(), Suites :: atom | [atom()] | all, Cases :: atom | [atom()] | all, Comment :: string(), Reason :: term()`.
  """.
  -spec get_tests(Specs) -> {ok, [{Specs, Tests}]} | {error, Reason}.
