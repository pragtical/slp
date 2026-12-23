-doc """
Erlang/OTP tools module. Call its exports as `fprof:Function(Args)`.
""".
-module(fprof).

  -doc """
  Equivalent to analyse([]).
  Types: `ServerPid :: pid(), Reason :: term()`.
  """.
  -spec analyse() -> ok | {error, Reason} | {'EXIT', ServerPid, Reason}.

  -doc """
  Analyses raw profile data in the fprof server.
  Types: `OptionName :: atom(), ServerPid :: pid(), Reason :: term(); ({OptionName, OptionValue}) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason} when OptionName :: atom(), OptionValue :: term(), ServerPid :: pid(), Reason :: term(); (OptionList) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason} when OptionList :: [Option], Option :: analyse_option(), ServerPid :: pid(), Reason :: term()`.
  """.
  -spec analyse(OptionName) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason}.

  -doc """
  Equivalent to analyse([{OptionName, OptionValue}]).
  Types: `OptionName :: atom(), OptionValue :: term(), ServerPid :: pid(), Reason :: term()`.
  """.
  -spec analyse(OptionName, OptionValue) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason}.

  -doc """
  Equivalent to apply(Func, Args, []).
  Types: `Func :: fun() | {Module :: module(), Function :: atom()}, Args :: [term()]`.
  """.
  -spec apply(Func, Args) -> term().

  -doc """
  Calls the given function surrounded by trace([start, ...]) and trace(stop).
  Types: `Module :: module(), Function :: atom(), Args :: [term()]; (Func, Args, OptionList) -> term() when Func :: fun() | {Module :: module(), Function :: atom()}, Args :: [term()], OptionList :: [Option], Option :: apply_option()`.
  """.
  -spec apply(Module, Function, Args) -> term().

  -doc """
  Equivalent to apply({Module, Function}, Args, OptionList).
  Types: `Module :: module(), Function :: atom(), Args :: [term()], OptionList :: [Option], Option :: apply_option()`.
  """.
  -spec apply(Module, Function, Args, OptionList) -> term().

  -doc """
  Equivalent to profile([]).
  Types: `ServerPid :: pid(), Reason :: term()`.
  """.
  -spec profile() -> ok | {error, Reason} | {'EXIT', ServerPid, Reason}.

  -doc """
  Compiles a trace into raw profile data held by the fprof server.
  Types: `OptionName :: atom(), Tracer :: pid(), ServerPid :: pid(), Reason :: term(); ({OptionName, OptionValue}) -> ok | {ok, Tracer} | {error, Reason} | {'EXIT', ServerPid, Reason} when OptionName :: atom(), OptionValue :: term(), Tracer :: pid(), ServerPid :: pid(), Reason :: term(); (OptionList) -> ok | {ok, Tracer} | {error, Reason} | {'EXIT', ServerPid, Reason} when OptionList :: [Option], Option :: profile_option(), Tracer :: pid(), ServerPid :: pid(), Reason :: term()`.
  """.
  -spec profile(OptionName) -> ok | {ok, Tracer} | {error, Reason} | {'EXIT', ServerPid, Reason}.

  -doc """
  Equivalent to profile([{OptionName, OptionValue}]).
  Types: `OptionName :: atom(), OptionValue :: term(), Tracer :: pid(), ServerPid :: pid(), Reason :: term()`.
  """.
  -spec profile(OptionName, OptionValue) -> ok | {ok, Tracer} | {error, Reason} | {'EXIT', ServerPid, Reason}.

  -doc """
  Starts the fprof server.
  Types: `Pid :: pid()`.
  """.
  -spec start() -> {ok, Pid} | {error, {already_started, Pid}}.

  -doc """
  Equivalent to stop(normal).
  """.
  -spec stop() -> ok.

  -doc """
  Stops the fprof server.
  Types: `Reason :: term()`.
  """.
  -spec stop(Reason) -> ok.

  -doc """
  Starts or stops tracing.
  Types: `ServerPid :: pid(), Reason :: term(); (OptionName) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason} when OptionName :: atom(), ServerPid :: pid(), Reason :: term(); ({OptionName, OptionValue}) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason} when OptionName :: atom(), OptionValue :: term(), ServerPid :: pid(), Reason :: term(); (OptionList) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason} when OptionList :: [Option], Option :: trace_option(), ServerPid :: pid(), Reason :: term()`.
  """.
  -spec trace(verbose) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason}.

  -doc """
  Starts or stop tracing.
  Types: `Filename :: file:filename(), ServerPid :: pid(), Reason :: term(); (verbose, Filename) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason} when Filename :: file:filename(), ServerPid :: pid(), Reason :: term(); (OptionName, OptionValue) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason} when OptionName :: atom(), OptionValue :: term(), ServerPid :: pid(), Reason :: term()`.
  """.
  -spec trace(start, Filename) -> ok | {error, Reason} | {'EXIT', ServerPid, Reason}.
