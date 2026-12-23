-doc """
Erlang/OTP megaco module. Call its exports as `megaco_tcp:Function(Args)`.
""".
-module(megaco_tcp).

  -doc """
  Stop receiving incoming messages on the socket.
  Types: `Handle :: handle()`.
  """.
  -spec block(Handle) -> ok.

  -doc """
  This function is used for closing an active TPKT connection.
  Types: `Handle :: handle()`.
  """.
  -spec close(Handle) -> ok.

  -doc """
  This function is used to open a TPKT connection.
  Types: `TransportRef :: pid() | RegName, RegName :: atom(), Opts :: [Option], Option :: {inet_backend, default | inet | socket} | {host, Host} | {port, PortNum} | {options, list()} | {receive_handle, term()} | {module, atom()}, Host :: inet:socket_address() | inet:hostname(), PortNum :: inet:port_number(), Handle :: handle(), ControlPid :: pid(), Reason :: term()`.
  """.
  -spec connect(TransportRef, Opts) -> {ok, Handle, ControlPid} | {error, Reason}.

  -doc """
  Get all counter values for all known connections.
  Types: `TotalStats :: [{Handle, [{Counter, integer()}]}], Handle :: handle(), Counter :: counter(), Reason :: term()`.
  """.
  -spec get_stats() -> {ok, TotalStats} | {error, Reason}.

  -doc """
  Get all counter values for a given (connection) handle.
  Types: `Handle :: handle(), Stats :: [{Counter, integer()}], Counter :: counter(), Reason :: term()`.
  """.
  -spec get_stats(Handle) -> {ok, Stats} | {error, Reason}.

  -doc """
  Get the value of a specific counter.
  Types: `Handle :: handle(), Counter :: counter(), Reason :: term()`.
  """.
  -spec get_stats(Handle, Counter) -> {ok, integer()} | {error, Reason}.

  -doc """
  This function is used for starting new TPKT listening socket for TCP/IP. The option list contains the socket definitions.
  Types: `TransportRef :: pid() | RegName, RegName :: atom(), Options :: [Option], Option :: {inet_backend, default | inet | socket} | {port, inet:port_number()} | {options, list()} | {receive_handle, term()}`.
  """.
  -spec listen(TransportRef, Options) -> ok.

  -doc """
  Reset all counters for all connections.
  """.
  -spec reset_stats() -> megaco:void().

  -doc """
  Reset all counters for the given connection.
  Types: `Handle :: handle()`.
  """.
  -spec reset_stats(Handle) -> megaco:void().

  -doc """
  Sends a message on a TPKT connection.
  Types: `Handle :: handle(), Msg :: binary() | iolist()`.
  """.
  -spec send_message(Handle, Msg) -> ok.

  -doc """
  This function is used to convert a socket handle() to a inet socket().
  Types: `Handle :: handle(), Socket :: inet:socket()`.
  """.
  -spec socket(Handle) -> Socket.

  -doc """
  This function is used for starting the TCP/IP transport service. Use exit(TransportRef, Reason) to stop the transport service.
  Types: `TransportRef :: pid()`.
  """.
  -spec start_transport() -> {ok, TransportRef}.

  -doc """
  Starting to receive incoming messages from the socket again.
  Types: `Handle :: handle()`.
  """.
  -spec unblock(Handle) -> ok.

  -doc """
  Upgrade the receive handle of the control process (e.g. after having changed protocol version).
  Types: `ControlPid :: pid(), NewRecvHandle :: term()`.
  """.
  -spec upgrade_receive_handle(ControlPid, NewRecvHandle) -> ok.
