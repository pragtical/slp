-doc """
Erlang/OTP tools module. Call its exports as `tprof:Function(Args)`.
""".
-module(tprof).

  -doc """
  Disables tracing functions matching the supplied pattern.
  """.
  -spec clear_pattern(module(), atom(), arity() | '_') -> ok.

  -doc """
  Equivalent to clear_pattern(Mod, Fun, Arity) but uses the provided Server.
  """.
  -spec clear_pattern(server(), module(), atom(), arity() | '_') -> ok.

  -doc """
  Returns statistics for current trace map.
  """.
  -spec collect() -> {trace_type(), [trace_info()]}.

  -doc """
  Equivalent to collect/0 but uses the provided Server.
  """.
  -spec collect(server()) -> {trace_type(), [trace_info()]}.

  -doc """
  Resumes previously paused profiling.
  """.
  -spec continue() -> ok | not_paused.

  -doc """
  Equivalent to continue/0 but uses the provided Server.
  """.
  -spec continue(server()) -> ok | not_paused.

  -doc """
  Equivalent to disable_trace(Spec, #{set_on_spawn => true}).
  Types: `Spec :: pid() | all | new | existing | {children | all_children, process()}; ([process()]) -> non_neg_integer() | {non_neg_integer(), [process()]}`.
  """.
  -spec disable_trace(Spec) -> non_neg_integer().

  -doc """
  Stops accumulating traces for specified processes.
  Types: `Spec :: pid() | all | new | existing | {children | all_children, process()}; ([process()], trace_options()) -> non_neg_integer() | {non_neg_integer(), [process()]}`.
  """.
  -spec disable_trace(Spec, trace_options()) -> non_neg_integer().

  -doc """
  Equivalent to enable_trace(Spec, #{set_on_spawn => true}).
  Types: `Spec :: pid() | all | new | existing | {children | all_children, process()}; (server(), [process()], trace_options()) -> non_neg_integer() | {non_neg_integer(), [process()]}`.
  """.
  -spec disable_trace(server(), Spec, trace_options()) -> non_neg_integer().

  -doc """
  Equivalent to enable_trace(Spec, #{set_on_spawn => true}).
  Types: `Spec :: pid() | all | new | existing | {children | all_children, process()}; ([process()]) -> non_neg_integer() | {non_neg_integer(), [process()]}`.
  """.
  -spec enable_trace(Spec) -> non_neg_integer().

  -doc """
  Similar to trace:process/4, but supports a few more options for tracing convenience.
  Types: `Spec :: pid() | all | new | existing; (Spec, trace_options()) -> Traced :: non_neg_integer() | {Traced :: non_neg_integer(), Failed :: [process()]} when Spec :: [process()] | {children | all_children, process()}`.
  """.
  -spec enable_trace(Spec, trace_options()) -> Traced :: non_neg_integer().

  -doc """
  Equivalent to enable_trace/2 but uses the provided Server.
  Types: `Spec :: pid() | all | new | existing | {children | all_children, process()}; (server(), [process()], trace_options()) -> non_neg_integer() | {non_neg_integer(), [process()]}`.
  """.
  -spec enable_trace(server(), Spec, trace_options()) -> non_neg_integer().

  -doc """
  Formats profile data transformed with inspect/3, outputting to the default output device.
  """.
  -spec format(profile_result() | #{pid() | all => profile_result()}) -> ok.

  -doc """
  Formats profile transformed with inspect/3, outputting to device IoDevice.
  """.
  -spec format(io:device(), profile_result() | #{pid() | all => profile_result()}) -> ok.

  -doc """
  Returns a map of module names to functions with their arities.
  """.
  -spec get_trace_map() -> trace_map().

  -doc """
  Equivalent to get_trace_map/0 but uses the provided Server.
  """.
  -spec get_trace_map(server()) -> trace_map().

  -doc """
  Equivalent to inspect(Profile, process, percent).
  """.
  -spec inspect({trace_type(), [trace_info()]}) -> #{all => profile_result()}.

  -doc """
  Transforms raw data returned by tracing BIFs into a form convenient for subsequent analysis and formatting.
  """.
  -spec inspect(Profile :: {trace_type(), [trace_info()]}, Type :: process | total, SortBy :: sort_by()) -> #{pid() | all => profile_result()}.

  -doc """
  Pauses trace collection for all currently traced functions, retaining existing traces.
  """.
  -spec pause() -> ok | not_running.

  -doc """
  Equivalent to pause/0 but uses the provided Server.
  """.
  -spec pause(server()) -> ok | not_running.

  -doc """
  Equivalent to profile(Fun, #{}).
  """.
  -spec profile(fun(() -> term())) -> ok | {term(), [trace_info()]}.

  -doc """
  Does ad-hoc profiling of the call Fun().
  """.
  -spec profile(fun(() -> term()), profile_options()) -> ok | {term(), {trace_type(), [trace_info()]}}.

  -doc """
  Equivalent to profile(Module, Function, Args, #{}).
  """.
  -spec profile(module(), Fun :: atom(), Args :: [term()]) -> ok | {term(), {trace_type(), [trace_info()]}}.

  -doc """
  Does ad-hoc profiling for the call apply(Module, Function, Args).
  """.
  -spec profile(module(), Fun :: atom(), Args :: [term()], profile_options()) -> ok | {term(), {trace_type(), [trace_info()]}}.

  -doc """
  Clears accumulated profiles and starts profiling if it was paused.
  """.
  -spec restart() -> ok.

  -doc """
  Equivalent to restart/0 but uses the provided Server.
  """.
  -spec restart(server()) -> ok.

  -doc """
  Enables tracing for all functions matching the supplied pattern.
  """.
  -spec set_pattern(module(), atom(), arity() | '_') -> ok | {error, {trace_pattern, trace_pattern()}}.

  -doc """
  Equivalent to set_pattern/3 but uses the provided Server.
  """.
  -spec set_pattern(server(), module(), atom(), arity() | '_') -> ok | {error, {trace_pattern, trace_pattern()}}.

  -doc """
  Equivalent to start(#{}).
  Types: `Server :: server(), Reason :: {already_started, pid()}`.
  """.
  -spec start() -> {ok, Server} | {error, Reason}.

  -doc """
  Starts the server, not supervised.
  Types: `Server :: server(), Reason :: {already_started, pid()}`.
  """.
  -spec start(Config :: start_options()) -> {ok, Server} | {error, Reason}.

  -doc """
  Equivalent to start_link(#{}).
  Types: `Server :: server(), Reason :: {already_started, pid()}`.
  """.
  -spec start_link() -> {ok, Server} | {error, Reason}.

  -doc """
  Equivalent to start/1 but also links the profiling server to the caller.
  Types: `Server :: server(), Reason :: {already_started, pid()}`.
  """.
  -spec start_link(Config :: start_options()) -> {ok, Server} | {error, Reason}.

  -doc """
  Stops the default tprof server and disable tracing enabled by the server.
  """.
  -spec stop() -> ok.

  -doc """
  Equivalent to stop/0 but uses the provided Server.
  """.
  -spec stop(server()) -> ok.
