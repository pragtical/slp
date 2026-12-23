-doc """
Erlang/OTP stdlib module. Call its exports as `shell_docs:Function(Args)`.
""".
-module(shell_docs).

  -doc """
  This function can be used to do whitespace normalization of application/erlang+html documentation.
  Types: `Docs :: chunk_elements(), NormalizedDocs :: chunk_elements()`.
  """.
  -spec normalize(Docs) -> NormalizedDocs.

  -doc """
  Equivalent to render(Module, Docs, #{}).
  Types: `Module :: module(), Docs :: docs_v1()`.
  """.
  -spec render(Module, Docs) -> unicode:chardata().

  -doc """
  Render module or function documentation.
  Types: `Module :: module(), Docs :: docs_v1(), Config :: config(); (Module, Function, Docs) -> Res when Module :: module(), Function :: atom(), Docs :: docs_v1(), Res :: unicode:chardata() | {error, function_missing}`.
  """.
  -spec render(Module, Docs, Config) -> unicode:chardata().

  -doc """
  Render function documentation.
  Types: `Module :: module(), Function :: atom(), Docs :: docs_v1(), Config :: config(), Res :: unicode:chardata() | {error, function_missing}; (Module, Function, Arity, Docs) -> Res when Module :: module(), Function :: atom(), Arity :: arity(), Docs :: docs_v1(), Res :: unicode:chardata() | {error, function_missing}`.
  """.
  -spec render(Module, Function, Docs, Config) -> Res.

  -doc """
  Render the documentation for a function.
  Types: `Module :: module(), Function :: atom(), Arity :: arity(), Docs :: docs_v1(), Config :: config(), Res :: unicode:chardata() | {error, function_missing}`.
  """.
  -spec render(Module, Function, Arity, Docs, Config) -> Res.

  -doc """
  Equivalent to render_callback(Module, Docs, #{}).
  Types: `Module :: module(), Docs :: docs_v1()`.
  """.
  -spec render_callback(Module, Docs) -> unicode:chardata().

  -doc """
  Render all callbacks in a module or callback documentation.
  Types: `Module :: module(), Docs :: docs_v1(), Config :: config(); (Module, Callback, Docs) -> Res when Module :: module(), Callback :: atom(), Docs :: docs_v1(), Res :: unicode:chardata() | {error, callback_missing}`.
  """.
  -spec render_callback(Module, Docs, Config) -> unicode:chardata().

  -doc """
  Render callback documentation.
  Types: `Module :: module(), Callback :: atom(), Docs :: docs_v1(), Config :: config(), Res :: unicode:chardata() | {error, callback_missing}; (Module, Callback, Arity, Docs) -> Res when Module :: module(), Callback :: atom(), Arity :: arity(), Docs :: docs_v1(), Res :: unicode:chardata() | {error, callback_missing}`.
  """.
  -spec render_callback(Module, Callback, Docs, Config) -> Res.

  -doc """
  Render the documentation of a callback in a module.
  Types: `Module :: module(), Callback :: atom(), Arity :: arity(), Docs :: docs_v1(), Config :: config(), Res :: unicode:chardata() | {error, callback_missing}`.
  """.
  -spec render_callback(Module, Callback, Arity, Docs, Config) -> Res.

  -doc """
  Equivalent to render_type(Module, Docs, #{}).
  Types: `Module :: module(), Docs :: docs_v1()`.
  """.
  -spec render_type(Module, Docs) -> unicode:chardata().

  -doc """
  Render all types in a module or type documentation.
  Types: `Module :: module(), Docs :: docs_v1(), Config :: config(); (Module, Type, Docs) -> Res when Module :: module(), Type :: atom(), Docs :: docs_v1(), Res :: unicode:chardata() | {error, type_missing}`.
  """.
  -spec render_type(Module, Docs, Config) -> unicode:chardata().

  -doc """
  Render type documentation.
  Types: `Module :: module(), Type :: atom(), Docs :: docs_v1(), Config :: config(), Res :: unicode:chardata() | {error, type_missing}; (Module, Type, Arity, Docs) -> Res when Module :: module(), Type :: atom(), Arity :: arity(), Docs :: docs_v1(), Res :: unicode:chardata() | {error, type_missing}`.
  """.
  -spec render_type(Module, Type, Docs, Config) -> Res.

  -doc """
  Render the documentation of a type in a module.
  Types: `Module :: module(), Type :: atom(), Arity :: arity(), Docs :: docs_v1(), Config :: config(), Res :: unicode:chardata() | {error, type_missing}`.
  """.
  -spec render_type(Module, Type, Arity, Docs, Config) -> Res.

  -doc """
  This function can be used to find out which tags are supported by application/erlang+html documentation.
  """.
  -spec supported_tags() -> [chunk_element_type()].

  -doc """
  This function can be used to do a basic validation of the doc content of application/erlang+html format.
  Types: `Module :: module() | docs_v1()`.
  """.
  -spec validate(Module) -> ok.
