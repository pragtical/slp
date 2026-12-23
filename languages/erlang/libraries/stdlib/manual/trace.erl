-doc """
Erlang/OTP kernel module. Call its exports as `trace:Function(Args)`.
""".
-module(trace).

  -doc """
  Equivalent to erlang:trace_delivered(Tracee) except that it is run within the given session/0.
  """.
  -spec delivered(Session :: session(), Tracee :: pid() | all) -> reference().

  -doc """
  Enable or disable call tracing for one or more functions.
  Types: `Session :: session(), MFA :: trace_pattern_mfa() | on_load, MatchSpec :: trace_match_spec() | boolean() | restart | pause, FlagList :: [trace_pattern_flag()]`.
  """.
  -spec function(Session, MFA, MatchSpec, FlagList) -> non_neg_integer().

  -doc """
  Return trace information about a port, process, function, or event.
  Types: `Session :: session(), PidPortFuncEvent :: pid() | port() | new | new_processes | new_ports | MFA | on_load | send | 'receive' | system, MFA :: {module(), atom(), arity()}, Item :: flags | tracer | traced | match_spec | meta | meta_match_spec | call_count | call_time | call_memory | all, Res :: trace_info_return()`.
  """.
  -spec info(Session, PidPortFuncEvent, Item) -> Res.

  -doc """
  Turn on or off trace flags for one or more ports.
  Types: `Session :: session(), Ports :: port() | all | existing | new, How :: boolean(), FlagList :: [trace_flag()]`.
  """.
  -spec port(Session, Ports, How, FlagList) -> integer().

  -doc """
  Turn on or off trace flags for one or more processes.
  Types: `Session :: session(), Procs :: pid() | all | existing | new, How :: boolean(), FlagList :: [trace_flag()]`.
  """.
  -spec process(Session, Procs, How, FlagList) -> integer().

  -doc """
  Set trace pattern for message receiving.
  Types: `Session :: session(), MatchSpec :: trace_match_spec() | boolean(), FlagList :: []`.
  """.
  -spec recv(Session, MatchSpec, FlagList) -> non_neg_integer().

  -doc """
  Set trace pattern for message sending.
  Types: `Session :: session(), MatchSpec :: trace_match_spec() | boolean(), FlagList :: []`.
  """.
  -spec send(Session, MatchSpec, FlagList) -> non_neg_integer().

  -doc """
  Create a new trace session.
  Types: `Name :: atom(), Tracer :: pid() | port() | {module(), term()}, Opts :: []`.
  """.
  -spec session_create(Name, Tracer, Opts) -> session().

  -doc """
  Destroy a trace session and cleanup all its settings on processes, ports, and functions.
  Types: `Session :: session()`.
  """.
  -spec session_destroy(Session) -> true | false.

  -doc """
  Return which trace sessions that affect a port, process, function, or event.
  Types: `PidPortFuncEvent :: all | pid() | port() | new | new_processes | new_ports | MFA | on_load | send | 'receive', MFA :: {module(), atom(), arity()}, Res :: undefined | [session_weak_ref()]`.
  """.
  -spec session_info(PidPortFuncEvent) -> Res.

  -doc """
  Enable/disable monitoring of system events.
  """.
  -spec system(Session :: session(), Event :: system_event(), Value :: system_value()) -> ok.
