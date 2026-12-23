-doc """
Erlang/OTP observer module. Call its exports as `ttb:Function(Args)`.
""".
-module(ttb).

  -doc """
  Equivalent to tpl/4.
  """.
  -spec ctp() -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  Types: `Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity()`.
  """.
  -spec ctp(Module | {Module, Function, Arity}) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec ctp(Module :: tp_module(), Function :: tp_function()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec ctp(Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  Types: `Event :: send | 'receive', MatchDesc :: [MatchNum], MatchNum :: {matched, node(), 1} | {matched, node(), 0, RPCError :: term()}`.
  """.
  -spec ctpe(Event) -> {ok, MatchDesc} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec ctpg() -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  Types: `Module :: tp_module()`.
  """.
  -spec ctpg(Module | {Module, Function :: tp_function(), Arity :: tp_arity()}) -> {ok, MatchDesc :: term()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec ctpg(Module :: tp_module(), Function :: tp_function()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec ctpg(Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec ctpl() -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  Types: `Module :: tp_module()`.
  """.
  -spec ctpl(Module | {Module, Function :: tp_function(), Arity :: tp_arity()}) -> {ok, MatchDesc :: term()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec ctpl(Module :: tp_module(), Function :: tp_function()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec ctpl(Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to format(Files, []).
  Types: `Files :: [file:filename()] | file:filename()`.
  """.
  -spec format(Files) -> ok | {error, term()}.

  -doc """
  Reads the specified binary trace log(s). The logs are processed in the order of their time stamps as long as option disable_sort is not specified.
  Types: `Files :: [file:filename()] | file:filename(), Options :: format_opts()`.
  """.
  -spec format(Files, Options) -> ok | {error, term()}.

  -doc """
  Returns the et handler, which can be used with format/2 or tracer/2.
  Types: `Fun :: fun(), InitState :: term()`.
  """.
  -spec get_et_handler() -> {Fun, InitState}.

  -doc """
  Lists all entries in the specified configuration file.
  Types: `ConfigFile :: file:filename(), Result :: Config | {error, term()}, Config :: [{integer(), mfas()}]`.
  """.
  -spec list_config(ConfigFile) -> Result.

  -doc """
  All calls to ttb is stored in the history. This function returns the current content of the history. Any entry can be reexecuted with run_history/1 or stored in a configuration file with write_config/2,3.
  Types: `History :: [{N :: integer(), Func :: function(), Args :: integer()}]`.
  """.
  -spec list_history() -> History | {error, term()}.

  -doc """
  Sets the specified trace flags on the specified processes or ports. Flag timestamp is always turned on.
  Types: `Item :: item(), Flags :: trace_flag() | [trace_flag()], Result :: {ok, [{item(), match_desc()}]}`.
  """.
  -spec p(Item, Flags) -> Result.

  -doc """
  Executes all entries in the specified configuration file. Notice that the history of the last trace is always available in file ttb_last_config.
  Types: `ConfigFile :: file:filename(), Result :: ok | {error, term()}`.
  """.
  -spec run_config(ConfigFile) -> Result.

  -doc """
  Executes selected entries from the specified configuration file. NumList is a list of integers pointing out the entries to be executed.
  Types: `ConfigFile :: file:filename(), NumList :: [integer()], Result :: ok | {error, term()}`.
  """.
  -spec run_config(ConfigFile, NumList) -> Result.

  -doc """
  Executes the specified entry or entries from the history list. To list history, use list_history/0.
  Types: `Entries :: [Entry] | Entry | all | all_silent, Entry :: integer()`.
  """.
  -spec run_history(Entries) -> ok | {error, term()}.

  -doc """
  Equivalent to seq_trigger_ms(all).
  """.
  -spec seq_trigger_ms() -> match_spec().

  -doc """
  A match specification can turn on or off sequential tracing. This function returns a match specification, which turns on sequential tracing with the specified Flags.
  Types: `Flags :: all | SeqTraceFlag | [SeqTraceFlag], SeqTraceFlag :: atom()`.
  """.
  -spec seq_trigger_ms(Flags) -> match_spec().

  -doc """
  This function is a shortcut allowing to start a trace with one command. Each tuple in Patterns is converted to a list, which in turn is passed to ttb:tpl/2,3,4.
  Types: `Nodes :: nodes(), Patterns :: [tuple()], FlagSpec :: {item(), trace_flag() | [trace_flag()]}, TracerOpts :: term(), Result :: {ok, [{item(), match_desc()}]}`.
  """.
  -spec start_trace(Nodes, Patterns, FlagSpec, TracerOpts) -> Result.

  -doc """
  Equivalent to stop([]).
  """.
  -spec stop() -> stopped | {stopped, Dir :: file:filename()}.

  -doc """
  Stops tracing on all nodes. 
  """.
  -spec stop(Opts :: stop_opts()) -> stopped | {stopped, Dir :: file:filename()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec tp(tp_module(), match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec tp(tp_module(), tp_function(), match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec tp(tp_module(), tp_function(), tp_arity(), match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  Types: `Event :: send | 'receive', MatchSpec :: match_spec()`.
  """.
  -spec tpe(Event, MatchSpec) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec tpl(tp_module(), match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl/4.
  """.
  -spec tpl(tp_module(), tp_function(), match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  These functions are to be used with trace flag call, send, and 'receive' for setting and clearing trace patterns.
  """.
  -spec tpl(tp_module(), tp_function(), tp_arity(), match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Equivalent to tracer(node()).
  """.
  -spec tracer() -> {ok, [node()]} | {error, term()}.

  -doc """
  Handy shortcuts for common tracing settings.
  """.
  -spec tracer(shell | dbg | nodes()) -> {ok, [node()]} | {error, term()}.

  -doc """
  Starts a file trace port on all specified nodes and points the system tracer for sequential tracing to the same port.
  Types: `Nodes :: nodes(), Opts :: Opt | [Opt], Opt :: {file, Client} | {handler, format_handler()} | {process_info, boolean()} | shell | {shell, ShellSpec} | {timer, TimerSpec} | {overload_check, {MSec, Module, Function}} | {flush, MSec} | resume | {resume, MSec} | {queue_size, non_neg_integer()}, TimerSpec :: MSec | {MSec, stop_opts()}, MSec :: timer:time(), Module :: atom(), Function :: atom(), Client :: File | {local, File}, File :: file:filename() | Wrap, Wrap :: {wrap, file:filename()} | {wrap, file:filename(), Size :: integer(), Count :: integer()}, ShellSpec :: true | false | only, Result :: {ok, [node()]} | {error, term()}`.
  """.
  -spec tracer(Nodes, Opts) -> Result.

  -doc """
  Equivalent to write_config(ConfigFile, Config, []).
  Types: `ConfigFile :: file:filename(), Config :: all | [integer()] | [mfas()], Result :: ok | {error, term()}`.
  """.
  -spec write_config(ConfigFile, Config) -> Result.

  -doc """
  Creates or extends a configuration file, which can be used for restoring a specific configuration later.
  Types: `ConfigFile :: file:filename(), Config :: all | [integer()] | [mfas()], Opts :: Opt | [Opt], Opt :: append, Result :: ok | {error, term()}`.
  """.
  -spec write_config(ConfigFile, Config, Opts) -> Result.

  -doc """
  File .ti contains {Key,ValueList} tuples. This function adds Data to the ValueList associated with Key. All information written with this function is included in the call to the format handler.
  Types: `Info :: Data :: term() | fun(() -> Data :: term())`.
  """.
  -spec write_trace_info(Key :: term(), Info) -> ok.
