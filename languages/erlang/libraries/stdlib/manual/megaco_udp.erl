-doc """
Erlang/OTP megaco module. Call its exports as `megaco_udp:Function(Args)`.
""".
-module(megaco_udp).

  -doc """
  Stop receiving incoming messages on the socket.
  Types: `Handle :: handle() | send_handle()`.
  """.
  -spec block(Handle) -> ok.

  -doc """
  This function is used for closing an active UDP socket.
  Types: `Handle :: handle() | send_handle()`.
  """.
  -spec close(Handle) -> ok.

  -doc """
  Creates a send handle from a transport handle. The send handle is intended to be used by megaco_udp:send_message/2.
  Types: `Handle :: handle(), Host :: inet:ip4_address() | inet:hostname(), Port :: inet:port_number()`.
  """.
  -spec create_send_handle(Handle, Host, Port) -> send_handle().

  -doc """
  Get all counter values for all known connections.
  Types: `TotalStats :: [{SH, [{Counter, integer()}]}], SH :: send_handle(), Counter :: counter(), Reason :: term()`.
  """.
  -spec get_stats() -> {ok, TotalStats} | {error, Reason}.

  -doc """
  Get all counter values for a given handle.
  Types: `SH :: send_handle(), Stats :: [{Counter, integer()}], Counter :: counter(), Reason :: term()`.
  """.
  -spec get_stats(SH) -> {ok, Stats} | {error, Reason}.

  -doc """
  Get the value of a specific counter.
  Types: `SH :: send_handle(), Counter :: counter(), Reason :: term()`.
  """.
  -spec get_stats(SH, Counter) -> {ok, integer()} | {error, Reason}.

  -doc """
  This function is used to open an UDP/IP socket.
  Types: `TransportRef :: pid(), Opts :: {inet_backend, default | inet | socket} | {port, PortNum} | {options, list()} | {receive_handle, term()} | {module, atom()}, PortNum :: inet:port_number(), Handle :: handle(), ControlPid :: pid(), Reason :: term()`.
  """.
  -spec open(TransportRef, Opts) -> {ok, Handle, ControlPid} | {error, Reason}.

  -doc """
  Reset all counters for all UDP handles.
  """.
  -spec reset_stats() -> megaco:void().

  -doc """
  Reset all counters for the given UDP handle.
  Types: `SH :: send_handle()`.
  """.
  -spec reset_stats(SH) -> megaco:void().

  -doc """
  Sends a message on a socket. The send handle is obtained by megacoudp:create_send_handle/3. Increments the NumOutMessages and NumOutOctets counters if message successfully sent. In case of a failure to send, the NumErrors counter is _not incremented. This is done elsewhere in the megaco app.
  Types: `SH :: send_handle(), Msg :: binary() | iolist()`.
  """.
  -spec send_message(SH, Msg) -> ok.

  -doc """
  This function is used to convert a socket handle() to a inet socket().
  Types: `Handle :: handle() | send_handle(), Socket :: inet:socket()`.
  """.
  -spec socket(Handle) -> Socket.

  -doc """
  This function is used for starting the UDP/IP transport service. Use exit(TransportRef, Reason) to stop the transport service.
  Types: `TransportRef :: pid()`.
  """.
  -spec start_transport() -> {ok, TransportRef}.

  -doc """
  Starting to receive incoming messages from the socket again.
  Types: `Handle :: handle() | send_handle()`.
  """.
  -spec unblock(Handle) -> ok.

  -doc """
  Update the receive handle of the control process (e.g. after having changed protocol version).
  Types: `ControlPid :: pid(), NewRecvHandle :: term()`.
  """.
  -spec upgrade_receive_handle(ControlPid, NewRecvHandle) -> ok.
