-doc """
Erlang/OTP runtime_tools module. Call its exports as `dbg:Function(Args)`.
""".
-module(dbg).

  -doc """
  Equivalent to c(Mod, Fun, Args, all).
  """.
  -spec c(Mod :: module(), Fun :: atom(), Args :: [term()]) -> term().

  -doc """
  Evaluates the expression apply(Mod, Fun, Args) with the trace flags in Flags set.
  """.
  -spec c(Mod :: module(), Fun :: atom(), Args :: [term()], Flags :: term()) -> term().

  -doc """
  Clears a node from the list of traced nodes.
  Types: `Nodename :: node()`.
  """.
  -spec cn(Nodename) -> ok.

  -doc """
  Equivalent to ctp({'_', '_', '_'}).
  """.
  -spec ctp() -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Disables call tracing for one or more functions specified by ModuleOrMFA.
  Types: `Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity()`.
  """.
  -spec ctp(Module | {Module, Function, Arity}) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to ctp({Module, Function, '_'}).
  """.
  -spec ctp(Module :: tp_module(), Function :: tp_function()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to ctp({Module, Function, Arity}).
  """.
  -spec ctp(Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Clears match specifications for the specified trace event (send or 'receive'), reverting to the default of tracing all triggered events.
  Types: `Event :: send | 'receive', MatchDesc :: [MatchNum], MatchNum :: {matched, node(), 1} | {matched, node(), 0, RPCError :: term()}`.
  """.
  -spec ctpe(Event) -> {ok, MatchDesc} | {error, term()}.

  -doc """
  Equivalent to ctpg({'_', '_', '_'}).
  """.
  -spec ctpg() -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Disables global call tracing for one or more functions specified by ModuleOrMFA.
  Types: `Module :: tp_module()`.
  """.
  -spec ctpg(Module | {Module, Function :: tp_function(), Arity :: tp_arity()}) -> {ok, MatchDesc :: term()} | {error, term()}.

  -doc """
  Equivalent to ctpg({Module, Function, '_'}).
  """.
  -spec ctpg(Module :: tp_module(), Function :: tp_function()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to ctpg({Module, Function, Arity}).
  """.
  -spec ctpg(Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to ctpl({'_', '_', '_'}).
  """.
  -spec ctpl() -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Disables local call tracing for one or more functions specified by ModuleOrMFA.
  Types: `Module :: tp_module()`.
  """.
  -spec ctpl(Module | {Module, Function :: tp_function(), Arity :: tp_arity()}) -> {ok, MatchDesc :: term()} | {error, term()}.

  -doc """
  Equivalent to ctpl({Module, Function, '_'}).
  """.
  -spec ctpl(Module :: tp_module(), Function :: tp_function()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Equivalent to ctpl({Module, Function, Arity}).
  """.
  -spec ctpl(Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity()) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Forgets all match specifications saved during calls to tp/2.
  """.
  -spec dtp() -> ok.

  -doc """
  Forgets a specific match specification saved during calls to tp/2.
  Types: `N :: tp_id()`.
  """.
  -spec dtp(N) -> ok.

  -doc """
  Equivalent to flush_trace_port(node()).
  """.
  -spec flush_trace_port() -> term().

  -doc """
  Equivalent to trace_port_control(Nodename, flush).
  """.
  -spec flush_trace_port(Nodename :: node()) -> ok | {error, Reason :: term()}.

  -doc """
  Pseudo function that by means of a parse transform translates the literal fun typed as parameter in the function call to a match specification.
  Types: `LiteralFun :: fun((term()) -> term()), MatchSpec :: match_spec()`.
  """.
  -spec fun2ms(LiteralFun) -> MatchSpec.

  -doc """
  Equivalent to get_tracer(node()).
  """.
  -spec get_tracer() -> term().

  -doc """
  Returns the process, port, or tracer module to which all trace messages are sent.
  Types: `Nodename :: atom(), Tracer :: port() | pid() | {module(), term()}`.
  """.
  -spec get_tracer(Nodename) -> {ok, Tracer}.

  -doc """
  Gives a list of items for brief online help.
  """.
  -spec h() -> ok.

  -doc """
  Gives a brief help text for functions in the dbg module.
  Types: `Item :: atom()`.
  """.
  -spec h(Item) -> ok.

  -doc """
  Displays information about all traced processes and ports.
  """.
  -spec i() -> ok.

  -doc """
  Shows the list of traced nodes on the console.
  """.
  -spec ln() -> ok.

  -doc """
  Lists all match specifications previously used in the session.
  """.
  -spec ltp() -> ok.

  -doc """
  Adds a remote node (Nodename) to the list of nodes where tracing is performed.
  Types: `Nodename :: node(), Reason :: term()`.
  """.
  -spec n(Nodename) -> {ok, Nodename} | {error, Reason}.

  -doc """
  Equivalent to p(Item, [m]).
  """.
  -spec p(Item :: term()) -> {ok, MatchDesc :: term()} | {error, term()}.

  -doc """
  Traces Item in accordance to the value specified by Flags.
  Types: `MatchDesc :: [MatchNum], MatchNum :: {matched, node(), integer()} | {matched, node(), 0, RPCError}, RPCError :: term()`.
  """.
  -spec p(Item :: term(), Flags :: term()) -> {ok, MatchDesc} | {error, term()}.

  -doc """
  Reads match specifications from a text file (possibly) generated by the wtp/1 function.
  Types: `Name :: string(), Error :: term()`.
  """.
  -spec rtp(Name) -> ok | {error, Error}.

  -doc """
  Runs dbg commands using the provides session, or creates a session for the duration of the call if a session name is provided.
  """.
  -spec session(atom(), fun(() -> term())) -> term(); (session(), fun(() -> term())) -> term().

  -doc """
  Create a new dbg session with the given Name.
  """.
  -spec session_create(atom()) -> session().

  -doc """
  Destroys a dbg session/0.
  """.
  -spec session_destroy(Session :: session()) -> ok.

  -doc """
  Stops the dbg server, clears all trace flags for all processes, clears all trace patterns for all functions, clears trace patterns for send/receive, shuts down all trace clients, and closes all trace ports.
  """.
  -spec stop() -> ok.

  -doc """
  Shuts down a previously started trace client.
  Types: `Pid :: pid()`.
  """.
  -spec stop_trace_client(Pid) -> ok.

  -doc """
  Enables call trace for one or more exported functions specified by ModuleOrMFA.
  Types: `Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity(), MatchSpec :: tp_match_spec()`.
  """.
  -spec tp(Module | {Module, Function, Arity}, MatchSpec) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Equivalent to tp({Module, Function, '_'}, MatchSpec).
  """.
  -spec tp(Module :: tp_module(), Function :: tp_function(), MatchSpec :: tp_match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Equivalent to tp({Module, Function, Arity}, MatchSpec).
  """.
  -spec tp(Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity(), MatchSpec :: tp_match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Associates a match specification with trace event send or 'receive'.
  Types: `Event :: send | 'receive', MatchSpec :: tp_match_spec()`.
  """.
  -spec tpe(Event, MatchSpec) -> {ok, MatchDesc :: match_desc()} | {error, term()}.

  -doc """
  Enables call trace for one or more functions specified by ModuleOrMFA.
  Types: `Module :: tp_module()`.
  """.
  -spec tpl(Module | {Module, Function :: tp_function(), Arity :: tp_arity()}, MatchSpec :: tp_match_spec()) -> {ok, MatchDesc :: term()} | {error, term()}.

  -doc """
  Equivalent to tpl({Module, Function, '_'}, MatchSpec).
  """.
  -spec tpl(Module :: tp_module(), Function :: tp_function(), MatchSpec :: tp_match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Equivalent to tpl({Module, Function, Arity}, MatchSpec).
  """.
  -spec tpl(Module :: tp_module(), Function :: tp_function(), Arity :: tp_arity(), MatchSpec :: tp_match_spec()) -> {ok, match_desc()} | {error, term()}.

  -doc """
  Starts a trace client that reads the output created by a trace port driver (see trace_port/2) and handles it in mostly the same way as a tracer process created by the tracer/0 function.
  Types: `IPClientPortSpec :: PortNumber | {Hostname, PortNumber}, PortNumber :: integer(), Hostname :: string(); (Type, Parameters) -> pid() when Type :: file | follow_file, Parameters :: Filename | WrapFilesSpec, Filename :: file:name_all(), WrapFilesSpec :: trace_wrap_files_spec()`.
  """.
  -spec trace_client(ip, IPClientPortSpec) -> pid().

  -doc """
  This function works exactly as trace_client/2, but allows you to write your own handler function.
  Types: `IPClientPortSpec :: PortNumber | {Hostname, PortNumber}, PortNumber :: integer(), Hostname :: string(), HandlerSpec :: handler_spec(); (Type, Parameters, HandlerSpec) -> pid() when Type :: file | follow_file, Parameters :: Filename | WrapFilesSpec, Filename :: string() | [string()] | atom(), WrapFilesSpec :: trace_wrap_files_spec(), HandlerSpec :: handler_spec()`.
  """.
  -spec trace_client(ip, IPClientPortSpec, HandlerSpec) -> pid().

  -doc """
  Creates a trace-port-generating fun that is suitable as the second argument to tracer/2.
  Types: `IpPortSpec :: PortNumber | {PortNumber, QueSize}, PortNumber :: integer(), QueSize :: integer(); (file, Parameters) -> fun(() -> port()) when Parameters :: Filename | WrapFilesSpec, Filename :: file:name_all(), WrapFilesSpec :: trace_wrap_files_spec()`.
  """.
  -spec trace_port(ip, IpPortSpec) -> fun(() -> port()).

  -doc """
  Equivalent to trace_port_control(node(), Operation).
  """.
  -spec trace_port_control(Operation :: term()) -> term().

  -doc """
  This function is used to do a control operation on the active trace port driver on the given node (Nodename).
  """.
  -spec trace_port_control(Nodename :: node(), Operation :: term()) -> ok | {ok, Result :: term()} | {error, Reason :: term()}.

  -doc """
  Starts a server on the local node that will be the recipient of all trace messages.
  """.
  -spec tracer() -> {ok, pid()} | {error, already_started}.

  -doc """
  Starts a tracer server with additional parameters on the local node.
  Types: `PortGenerator :: fun(() -> port()); (process, HandlerSpec) -> {ok, pid()} | {error, Error :: term()} when HandlerSpec :: {HandlerFun, InitialData :: term()}, HandlerFun :: fun((Event :: term(), Data :: term()) -> NewData :: term()); (module, ModuleSpec) -> {ok, pid()} | {error, Error :: term()} when ModuleSpec :: fun(() -> {TracerModule, TracerState}) | {TracerModule, TracerState}, TracerModule :: atom(), TracerState :: term(); (file, Filename) -> {ok, pid()} | {error, Error :: term()} when Filename :: file:name_all()`.
  """.
  -spec tracer(port, PortGenerator) -> {ok, pid()} | {error, Error :: term()}.

  -doc """
  This function is equivalent to tracer/2, but acts on the given node.
  """.
  -spec tracer(Nodename :: node(), Type :: term(), Data :: term()) -> {ok, Nodename :: node()} | {error, Reason :: term()}.

  -doc """
  Saves all match specifications saved during the session (by calls to tp/2 or tpl/2), as well as built-in match specifications, in a text file with the name designated by Name.
  Types: `Name :: string(), IOError :: term()`.
  """.
  -spec wtp(Name) -> ok | {error, IOError}.
