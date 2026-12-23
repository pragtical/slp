-doc """
Erlang/OTP kernel module. Call its exports as `gen_sctp:Function(Args)`.
""".
-module(gen_sctp).

  -doc """
  Abort an association.
  Types: `Socket :: sctp_socket(), Assoc :: #sctp_assoc_change{state :: term(), error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}`.
  """.
  -spec abort(Socket, Assoc) -> ok | {error, inet:posix()}.

  -doc """
  Close an SCTP socket.
  Types: `Socket :: sctp_socket()`.
  """.
  -spec close(Socket) -> ok | {error, inet:posix()}.

  -doc """
  Equivalent to connect(Socket, SockAddr, Opts, infinity).
  Types: `Socket :: sctp_socket(), SockAddr :: socket:sockaddr_in() | socket:sockaddr_in6(), Opts :: [Opt :: option()]`.
  """.
  -spec connect(Socket, SockAddr, Opts) -> {ok, #sctp_assoc_change{state :: comm_up, error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}} | {error, #sctp_assoc_change{state :: cant_assoc, error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}} | {error, inet:posix()}.

  -doc """
  Establish an association with a peer.
  Types: `Socket :: sctp_socket(), SockAddr :: socket:sockaddr_in() | socket:sockaddr_in6(), Opts :: [Opt :: option()], Timeout :: timeout(); (Socket, Addr, Port, Opts) -> {ok, #sctp_assoc_change{state :: comm_up, error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}} | {error, #sctp_assoc_change{state :: cant_assoc, error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}} | {error, inet:posix()} when Socket :: sctp_socket(), Addr :: inet:ip_address() | inet:hostname(), Port :: inet:port_number(), Opts :: [Opt :: option()]`.
  """.
  -spec connect(Socket, SockAddr, Opts, Timeout) -> {ok, #sctp_assoc_change{state :: comm_up, error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}} | {error, #sctp_assoc_change{state :: cant_assoc, error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}} | {error, inet:posix()}.

  -doc """
  Establish an association with a peer.
  Types: `Socket :: sctp_socket(), Addr :: inet:ip_address() | inet:hostname(), Port :: inet:port_number(), Opts :: [Opt :: option()], Timeout :: timeout()`.
  """.
  -spec connect(Socket, Addr, Port, Opts, Timeout) -> {ok, #sctp_assoc_change{state :: comm_up, error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}} | {error, #sctp_assoc_change{state :: cant_assoc, error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}} | {error, inet:posix()}.

  -doc """
  Equivalent to connect_init(Socket, SockAddr, Opts, infinity).
  Types: `Socket :: sctp_socket(), SockAddr :: socket:sockaddr_in() | socket:sockaddr_in6(), Opts :: [option()]`.
  """.
  -spec connect_init(Socket, SockAddr, Opts) -> ok | {error, inet:posix()}.

  -doc """
  Start establishing an association with a peer.
  Types: `Socket :: sctp_socket(), SockAddr :: socket:sockaddr_in() | socket:sockaddr_in6(), Opts :: [option()], Timeout :: timeout(); (Socket, Addr, Port, Opts) -> ok | {error, inet:posix()} when Socket :: sctp_socket(), Addr :: inet:ip_address() | inet:hostname(), Port :: inet:port_number(), Opts :: [option()]`.
  """.
  -spec connect_init(Socket, SockAddr, Opts, Timeout) -> ok | {error, inet:posix()}.

  -doc """
  Start establishing an association with a peer.
  Types: `Socket :: sctp_socket(), Addr :: inet:ip_address() | inet:hostname(), Port :: inet:port_number(), Opts :: [option()], Timeout :: timeout()`.
  """.
  -spec connect_init(Socket, Addr, Port, Opts, Timeout) -> ok | {error, inet:posix()}.

  -doc """
  Start establishing an association with a peer (multiple addresses).
  Types: `Socket :: sctp_socket(), SockAddrs :: [{inet:ip_address(), inet:port_number()} | inet:family_address() | socket:sockaddr_in() | socket:sockaddr_in6()], Opts :: [option()]`.
  """.
  -spec connectx_init(Socket, SockAddrs, Opts) -> {ok, assoc_id()} | {error, inet:posix()}.

  -doc """
  Equivalent to connectx_init(Socket, Addrs, Port, Opts, infinity).
  Types: `Socket :: sctp_socket(), Addrs :: [inet:ip_address() | inet:hostname()], Port :: inet:port_number() | atom(), Opts :: [option()]`.
  """.
  -spec connectx_init(Socket, Addrs, Port, Opts) -> {ok, assoc_id()} | {error, inet:posix()}.

  -doc """
  Start establishing an association with a peer (multiple addresses).
  Types: `Socket :: sctp_socket(), Addrs :: [inet:ip_address() | inet:hostname()], Port :: inet:port_number() | atom(), Opts :: [option()], Timeout :: timeout()`.
  """.
  -spec connectx_init(Socket, Addrs, Port, Opts, Timeout) -> {ok, assoc_id()} | {error, inet:posix()}.

  -doc """
  Change the controlling process (owner) of a socket.
  Types: `Socket :: sctp_socket(), Pid :: pid(), Reason :: closed | not_owner | badarg | inet:posix()`.
  """.
  -spec controlling_process(Socket, Pid) -> ok | {error, Reason}.

  -doc """
  Terminate an association gracefully.
  Types: `Socket :: sctp_socket(), Assoc :: #sctp_assoc_change{state :: term(), error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()}, Reason :: term()`.
  """.
  -spec eof(Socket, Assoc) -> ok | {error, Reason}.

  -doc """
  Translate an error number into a string or atom.
  Types: `ErrorNumber :: integer()`.
  """.
  -spec error_string(ErrorNumber) -> ok | string() | unknown_error.

  -doc """
  Make an SCTP socket listen to incoming associations.
  Types: `Socket :: sctp_socket(), IsServer :: boolean(), Reason :: term(); (Socket, Backlog) -> ok | {error, Reason} when Socket :: sctp_socket(), Backlog :: integer(), Reason :: term()`.
  """.
  -spec listen(Socket, IsServer) -> ok | {error, Reason}.

  -doc """
  Equivalent to open([]).
  Types: `Socket :: sctp_socket()`.
  """.
  -spec open() -> {ok, Socket} | {error, inet:posix()}.

  -doc """
  Create an SCTP socket.
  Types: `Port :: inet:port_number(), Socket :: sctp_socket(); (Opts) -> {ok, Socket} | {error, inet:posix()} when Opts :: [Opt], Opt :: {ifaddr, IP | SockAddr} | {ip, IP} | {port, Port} | inet:address_family() | {type, SockType} | {netns, file:filename_all()} | {bind_to_device, binary()} | option(), IP :: inet:ip_address() | any | loopback, SockAddr :: socket:sockaddr_in() | socket:sockaddr_in6(), Port :: inet:port_number(), SockType :: seqpacket | stream, Socket :: sctp_socket()`.
  """.
  -spec open(Port) -> {ok, Socket} | {error, inet:posix()}.

  -doc """
  Equivalent to open([{port, Port} | Opts]).
  """.
  -spec open(Port :: integer(), Opts :: [term()]) -> _.

  -doc """
  Branch off an association into a new socket of type stream.
  Types: `Socket :: sctp_socket(), Assoc :: #sctp_assoc_change{state :: term(), error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()} | assoc_id(), NewSocket :: sctp_socket(), Reason :: term()`.
  """.
  -spec peeloff(Socket, Assoc) -> {ok, NewSocket} | {error, Reason}.

  -doc """
  Equivalent to recv(Socket, infinity).
  Types: `Socket :: sctp_socket(), FromIP :: inet:ip_address(), FromPort :: inet:port_number(), AncData :: [#sctp_sndrcvinfo{stream :: term(), ssn :: term(), flags :: term(), ppid :: term(), context :: term(), timetolive :: term(), tsn :: term(), cumtsn :: term(), assoc_id :: term()} | inet:ancillary_data()], Data :: binary() | string() | #sctp_sndrcvinfo{stream :: term(), ssn :: term(), flags :: term(), ppid :: term(), context :: term(), timetolive :: term(), tsn :: term(), cumtsn :: term(), assoc_id :: term()} | #sctp_assoc_change{state :: term(), error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()} | #sctp_paddr_change{addr :: term(), state :: term(), error :: term(), assoc_id :: term()} | #sctp_adaptation_event{adaptation_ind :: term(), assoc_id :: term()}, Reason :: inet:posix() | #sctp_send_failed{flags :: term(), error :: term(), info :: term(), assoc_id :: term(), data :: term()} | #sctp_paddr_change{addr :: term(), state :: term(), error :: term(), assoc_id :: term()} | #sctp_pdapi_event{indication :: term(), assoc_id :: term()} | #sctp_remote_error{error :: term(), assoc_id :: term(), data :: term()} | #sctp_shutdown_event{assoc_id :: term()}`.
  """.
  -spec recv(Socket) -> {ok, {FromIP, FromPort, AncData, Data}} | {error, Reason}.

  -doc """
  Receive a Data message.
  Types: `Socket :: sctp_socket(), Timeout :: timeout(), FromIP :: inet:ip_address(), FromPort :: inet:port_number(), AncData :: [#sctp_sndrcvinfo{stream :: term(), ssn :: term(), flags :: term(), ppid :: term(), context :: term(), timetolive :: term(), tsn :: term(), cumtsn :: term(), assoc_id :: term()} | inet:ancillary_data()], Data :: binary() | string() | #sctp_sndrcvinfo{stream :: term(), ssn :: term(), flags :: term(), ppid :: term(), context :: term(), timetolive :: term(), tsn :: term(), cumtsn :: term(), assoc_id :: term()} | #sctp_assoc_change{state :: term(), error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()} | #sctp_paddr_change{addr :: term(), state :: term(), error :: term(), assoc_id :: term()} | #sctp_adaptation_event{adaptation_ind :: term(), assoc_id :: term()}, Reason :: inet:posix() | #sctp_send_failed{flags :: term(), error :: term(), info :: term(), assoc_id :: term(), data :: term()} | #sctp_paddr_change{addr :: term(), state :: term(), error :: term(), assoc_id :: term()} | #sctp_pdapi_event{indication :: term(), assoc_id :: term()} | #sctp_remote_error{error :: term(), assoc_id :: term(), data :: term()} | #sctp_shutdown_event{assoc_id :: term()}`.
  """.
  -spec recv(Socket, Timeout) -> {ok, {FromIP, FromPort, AncData, Data}} | {error, Reason}.

  -doc """
  Send a Data message, full-featured.
  Types: `Socket :: sctp_socket(), SndRcvInfo :: #sctp_sndrcvinfo{stream :: term(), ssn :: term(), flags :: term(), ppid :: term(), context :: term(), timetolive :: term(), tsn :: term(), cumtsn :: term(), assoc_id :: term()}, Data :: binary() | iolist(), Reason :: term()`.
  """.
  -spec send(Socket, SndRcvInfo, Data) -> ok | {error, Reason}.

  -doc """
  Send a data message.
  Types: `Socket :: sctp_socket(), Assoc :: #sctp_assoc_change{state :: term(), error :: term(), outbound_streams :: term(), inbound_streams :: term(), assoc_id :: term()} | assoc_id(), Stream :: integer(), Data :: binary() | iolist(), Reason :: term()`.
  """.
  -spec send(Socket, Assoc, Stream, Data) -> ok | {error, Reason}.
