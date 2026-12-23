-doc """
Erlang/OTP et module. Call its exports as `et_collector:Function(Args)`.
""".
-module(et_collector).

  -doc """
  Change active trace pattern globally on all trace nodes.
  Types: `CollectorPid :: pid(), RawPattern :: {module(), min | max | level()}, TracePattern :: [{[term()] | '_' | atom(), [term()], [term()]}]`.
  """.
  -spec change_pattern(CollectorPid, RawPattern) -> {old_pattern, TracePattern}.

  -doc """
  Clear the event table.
  Types: `Handle :: CollectorPid | table_handle(), CollectorPid :: pid()`.
  """.
  -spec clear_table(Handle) -> ok.

  -doc """
  Delete a dictionary entry and send a {et, {dict_delete, Key}} tuple to all registered subscribers.
  """.
  -spec dict_delete(CollectorPid :: pid(), Key :: term()) -> ok.

  -doc """
  Insert a dictionary entry and send a {et, {dict_insert, Key, Val}} tuple to all registered subscribers.
  Types: `CollectorPid :: pid(), What :: {filter, atom()} | {subscriber, pid()} | Key, Key :: term(), Value :: collector_fun() | term()`.
  """.
  -spec dict_insert(CollectorPid, What, Value) -> ok.

  -doc """
  Lookup a dictionary entry and return zero or one value.
  """.
  -spec dict_lookup(CollectorPid :: pid(), Key :: term()) -> [Val :: term()].

  -doc """
  Match some dictionary entries
  Types: `KeyPattern :: ets_match_object_pattern(), ValPattern :: ets_match_object_pattern(), Match :: {Key :: term(), Val :: term()}`.
  """.
  -spec dict_match(CollectorPid :: pid(), {KeyPattern, ValPattern}) -> [Match].

  -doc """
  Return a the identity of the globally registered collector if there is any.
  """.
  -spec get_global_pid() -> CollectorPid :: pid().

  -doc """
  Equivalent to iterate(Handle, Prev, Limit, undefined, Prev).
  Types: `Handle :: CollectorPid | table_handle(), CollectorPid :: pid(), Prev :: first | last | term(), Limit :: Done | Forward | Backward, Done :: 0, Forward :: pos_integer(), Backward :: neg_integer(), NewAcc :: term()`.
  """.
  -spec iterate(Handle, Prev, Limit) -> NewAcc.

  -doc """
  Iterate over the currently stored events.
  Types: `Handle :: CollectorPid | table_handle(), CollectorPid :: pid(), Prev :: first | last | term(), Limit :: Done | Forward | Backward, Done :: 0, Forward :: pos_integer() | infinity, Backward :: neg_integer() | '-infinity', Fun :: fun((event(), Acc) -> NewAcc) | undefined, Acc :: term(), NewAcc :: term()`.
  """.
  -spec iterate(Handle, Prev, Limit, Fun, Acc) -> NewAcc.

  -doc """
  Make a key out of an event record or an old key.
  Types: `Handle :: table_handle() | trace_ts | event_ts, Stuff :: event() | Key, Key :: event_ts() | trace_ts()`.
  """.
  -spec make_key(Handle, Stuff) -> Key.

  -doc """
  Sends a message to all registered subscribers.
  """.
  -spec multicast(CollectorPid :: pid(), Msg :: term()) -> ok.

  -doc """
  Equivalent to report_event/6.
  Types: `Handle :: table_handle() | (CollectorPid :: pid()), TraceOrEvent :: event() | TraceData | end_of_trace, TraceData :: tuple(), Continuation :: table_handle()`.
  """.
  -spec report(Handle, TraceOrEvent) -> {ok, Continuation}.

  -doc """
  Equivalent to report_event/6.
  Types: `Handle :: CollectorPid :: pid() | table_handle(), DetailLevel :: level(), FromTo :: actor(), Label :: term(), Contents :: [{Key :: term(), Value :: term()}] | term(), Continuation :: table_handle()`.
  """.
  -spec report_event(Handle, DetailLevel, FromTo, Label, Contents) -> {ok, Continuation}.

  -doc """
  Report an event to the collector.
  Types: `Handle :: CollectorPid :: pid() | table_handle(), DetailLevel :: level(), From :: actor(), To :: actor(), Label :: term(), Contents :: [{Key :: term(), Value :: term()}] | term(), Continuation :: table_handle()`.
  """.
  -spec report_event(Handle, DetailLevel, From, To, Label, Contents) -> {ok, Continuation}.

  -doc """
  Save the events to a file.
  Types: `CollectorPid :: pid(), FileName :: file:filename(), Option :: existing | write | append | keep | clear`.
  """.
  -spec save_event_file(CollectorPid, FileName, [Option]) -> ok | {error, term()}.

  -doc """
  Start a collector process.
  Types: `Options :: [option()]`.
  """.
  -spec start_link(Options) -> {ok, Pid :: pid()} | {error, term()}.

  -doc """
  Load raw Erlang trace from a file, port or process.
  Types: `CollectorPid :: pid(), Type :: event_file | dbg_trace_type(), Parameter :: dbg_trace_parameters()`.
  """.
  -spec start_trace_client(CollectorPid, Type, Parameter) -> file_loaded | {trace_client_pid, pid()}.

  -doc """
  Stop a collector process.
  """.
  -spec stop(pid()) -> ok.
