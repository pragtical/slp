-doc """
Erlang/OTP common_test module. Call its exports as `ct_doctest:Function(Args)`.
""".
-module(ct_doctest).

  -doc """
  Equivalent to file(File, [], []).
  """.
  -spec file(file:filename()) -> ok | {error, term()} | no_return().

  -doc """
  Equivalent to file(File, [], Options).
  """.
  -spec file(file:filename(), options()) -> ok | {comment, string()} | {error, term()} | no_return().

  -doc """
  Run doctests for a markdown file.
  """.
  -spec file(File :: file:filename(), Bindings :: [{atom(), term()}], Options :: options()) -> ok | {comment, string()} | {error, term()} | no_return().

  -doc """
  Equivalent to module(Module, []).
  """.
  -spec module(module()) -> ok | {comment, string()} | {error, term()} | no_return().

  -doc """
  Equivalent to module(Module, [], Options).
  """.
  -spec module(module(), options()) -> ok | {comment, string()} | {error, term()} | no_return().

  -doc """
  Run tests for the documentation in a module with EEP-48 docs.
  Types: `KFA :: {Kind :: function | type | callback, atom(), arity()}, Bindings :: [{KFA | moduledoc, erl_eval:binding_struct()}]`.
  """.
  -spec module(Module :: module(), Bindings, Options :: options()) -> ok | {comment, string()} | {error, term()} | no_return().
