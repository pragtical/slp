-doc """
Erlang/OTP diameter module. Call its exports as `diameter_tcp:Function(Args)`.
""".
-module(diameter_tcp).

  -doc """
  start({Type, Ref}, Svc, [Opt]) -> {ok, Pid} | {ok, Pid, [LAddr]} | {error, Reason}
  Types: `Ref :: diameter:transport_ref(); ({connect, Ref}, #diameter_service{pid :: term(), capabilities :: term(), applications :: term()}, [connect_option()]) -> {ok, pid()} when Ref :: diameter:transport_ref()`.
  """.
  -spec start({accept, Ref}, #diameter_service{pid :: term(), capabilities :: term(), applications :: term()}, [listen_option()]) -> {ok, pid(), [inet:ip_address()]}.
