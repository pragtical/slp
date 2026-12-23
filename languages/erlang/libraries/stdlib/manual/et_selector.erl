-doc """
Erlang/OTP et module. Call its exports as `et_selector:Function(Args)`.
""".
-module(et_selector).

  -doc """
  Activates/deactivates tracing by changing the current trace pattern.
  Types: `Pattern :: DetailLevel | TracePattern | EmptyTracePattern, DetailLevel :: level(), TracePattern :: [{[term()] | '_' | atom(), [term()], [term()]}], EmptyTracePattern :: []`.
  """.
  -spec change_pattern({Mod :: module(), Pattern}) -> ok.

  -doc """
  Makes a trace pattern suitable to feed change_pattern/1
  Types: `RawPattern :: level(), TracePattern :: [{[term()] | '_' | atom(), [term()], [term()]}]`.
  """.
  -spec make_pattern({Mod :: module(), RawPattern}) -> {Mod :: module(), TracePattern}.

  -doc """
  Transforms trace data and makes an event record out of it.
  Types: `Mod :: module(), ValidTraceData :: ErlangTraceData | event(), ErlangTraceData :: {trace, pid(), atom(), term()} | {trace, pid(), atom(), term(), term()} | {trace_ts, pid(), atom(), term(), TS :: {integer(), integer(), integer()}} | {trace_ts, pid(), atom(), term(), term(), TS :: {integer(), integer(), integer()}} | {seq_trace, atom(), term()} | {seq_trace, atom(), term(), TS :: {integer(), integer(), integer()}} | {drop, integer()}`.
  """.
  -spec parse_event(Mod, ValidTraceData) -> boolean | {true, event()}.
