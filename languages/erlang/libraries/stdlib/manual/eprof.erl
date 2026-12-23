-doc """
Erlang/OTP tools module. Call its exports as `eprof:Function(Args)`.
""".
-module(eprof).

  -doc """
  Equivalent to analyze(procs, []).
  """.
  -spec analyze() -> ok | nothing_to_analyze.

  -doc """
  If TypeOpts is an atom, it is assumed to be a module name, and this call is equivalent to analyze(TypeOpts, []).
  Types: `TypeOpts :: analyze_type()`.
  """.
  -spec analyze(TypeOpts) -> ok | nothing_to_analyze.

  -doc """
  Call this function when profiling has been stopped to display the results.
  Types: `Type :: analyze_type(), Options :: [Option], Option :: {filter, Filter} | {sort, Sort}, Filter :: [{calls, non_neg_integer()} | {time, float()}], Sort :: time | calls | mfa`.
  """.
  -spec analyze(Type, Options) -> ok | nothing_to_analyze.

  -doc """
  Call this function to ensure that the results displayed by analyze/0,1,2 are printed to the file File as well as to the screen.
  Types: `File :: atom() | file:filename()`.
  """.
  -spec log(File) -> ok.

  -doc """
  If FunRootset is a fun, this call is equivalent to profile([], FunRootset).
  Types: `Fun :: fun(() -> term()), Value :: term(), Reason :: term(); (Rootset) -> profiling | {error, Reason} when Rootset :: [atom() | pid()], Reason :: term()`.
  """.
  -spec profile(Fun) -> {ok, Value} | {error, Reason}.

  -doc """
  If Arg1 is a fun and Arg2 is list, this call is equivalent to profile([], Arg1, {'_','_','_'}, Arg2).
  Types: `Fun :: fun(() -> term()), Options :: [set_on_spawn | {set_on_spawn, boolean()}], Value :: term(), Reason :: term(); (Rootset, Fun) -> {ok, Value} | {error, Reason} when Rootset :: [atom() | pid()], Fun :: fun(() -> term()), Value :: term(), Reason :: term()`.
  """.
  -spec profile(Fun, Options) -> {ok, Value} | {error, Reason}.

  -doc """
  Equivalent to profile(Rootset, Fun, Pattern, [{set_on_spawn, true}]).
  Types: `Rootset :: [atom() | pid()], Fun :: fun(() -> term()), Pattern :: trace_pattern_mfa(), Value :: term(), Reason :: term()`.
  """.
  -spec profile(Rootset, Fun, Pattern) -> {ok, Value} | {error, Reason}.

  -doc """
  This function spawns a process that applies a fun or an an function, and then starts profiling for the spawned proceses as well as the processes in Rootset (and any new processes spawned from them).
  Types: `Rootset :: [atom() | pid()], Module :: module(), Function :: atom(), Args :: [term()], Value :: term(), Reason :: term(); (Rootset, Fun, Pattern, Options) -> {ok, Value} | {error, Reason} when Rootset :: [atom() | pid()], Fun :: fun(() -> term()), Pattern :: trace_pattern_mfa(), Options :: [set_on_spawn | {set_on_spawn, boolean()}], Value :: term(), Reason :: term()`.
  """.
  -spec profile(Rootset, Module, Function, Args) -> {ok, Value} | {error, Reason}.

  -doc """
  Equivalent to profile(Rootset, Module, Function, Args, Pattern, [{set_on_spawn, true}]).
  Types: `Rootset :: [atom() | pid()], Module :: module(), Function :: atom(), Args :: [term()], Pattern :: trace_pattern_mfa(), Value :: term(), Reason :: term()`.
  """.
  -spec profile(Rootset, Module, Function, Args, Pattern) -> {ok, Value} | {error, Reason}.

  -doc """
  This function spawns a process P that apply(Module, Function, Args), and then starts profiling for P and the processes in Rootset (and any new processes spawned from them).
  Types: `Rootset :: [atom() | pid()], Module :: module(), Function :: atom(), Args :: [term()], Pattern :: trace_pattern_mfa(), Options :: [set_on_spawn | {set_on_spawn, boolean()}], Value :: term(), Reason :: term()`.
  """.
  -spec profile(Rootset, Module, Function, Args, Pattern, Options) -> {ok, Value} | {error, Reason}.

  -doc """
  Starts the Eprof server which holds the internal state of the collected data.
  Types: `Pid :: pid(), Reason :: {already_started, Pid}`.
  """.
  -spec start() -> {ok, Pid} | {error, Reason}.

  -doc """
  Equivalent to start_profiling(Rootset, {'_', '_', '_'}).
  Types: `Rootset :: [atom() | pid()], Reason :: term()`.
  """.
  -spec start_profiling(Rootset) -> profiling | {error, Reason}.

  -doc """
  Equivalent to start_profiling(Rootset, Pattern, [{set_on_spawn, true}]).
  Types: `Rootset :: [atom() | pid()], Pattern :: trace_pattern_mfa(), Reason :: term()`.
  """.
  -spec start_profiling(Rootset, Pattern) -> profiling | {error, Reason}.

  -doc """
  Starts profiling for the processes in Rootset (and any new processes spawned from them).
  Types: `Rootset :: [atom() | pid()], Pattern :: trace_pattern_mfa(), Options :: [set_on_spawn | {set_on_spawn, boolean()}], Reason :: term()`.
  """.
  -spec start_profiling(Rootset, Pattern, Options) -> profiling | {error, Reason}.

  -doc """
  Stops the Eprof server.
  """.
  -spec stop() -> stopped.

  -doc """
  Stops profiling started with start_profiling/1 or profile/1.
  """.
  -spec stop_profiling() -> profiling_stopped | profiling_already_stopped.
