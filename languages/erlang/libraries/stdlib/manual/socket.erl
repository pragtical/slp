-doc """
Erlang/OTP kernel module. Call its exports as `socket:Function(Args)`.
""".
-module(socket).

  -doc """
  Equivalent to accept(ListenSocket, infinity).
  Types: `Result :: {ok, Socket} | {error, Reason}, ListenSocket :: socket(), Socket :: socket(), Reason :: dynamic()`.
  """.
  -spec accept(ListenSocket) -> Result.

  -doc """
  Accept a connection on a listening socket.
  Types: `ListenSocket :: socket(), Socket :: socket(), Reason :: posix() | closed | invalid() | {create_accept_socket, posix()} | {add_socket, posix()} | {update_accept_context, posix()}; (ListenSocket, Timeout :: non_neg_integer()) -> {ok, Socket} | {error, Reason} when ListenSocket :: socket(), Socket :: socket(), Reason :: posix() | closed | invalid() | timeout | {create_accept_socket, posix()} | {add_socket, posix()} | {update_accept_context, posix()}; (ListenSocket, nowait | (Handle :: select_handle() | completion_handle())) -> {ok, Socket} | {select, SelectInfo} | {completion, CompletionInfo} | {error, Reason} when ListenSocket :: socket(), Socket :: socket(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid() | {create_accept_socket, posix()} | {add_accept_socket, posix()} | {update_accept_context, posix()}`.
  """.
  -spec accept(ListenSocket, Timeout :: infinity) -> {ok, Socket} | {error, Reason}.

  -doc """
  Bind a name to a socket.
  Types: `Socket :: socket(), Addr :: sockaddr() | any | broadcast | loopback, Reason :: posix() | closed | invalid()`.
  """.
  -spec bind(Socket, Addr) -> ok | {error, Reason}.

  -doc """
  Bind a list of socket addreses to a socket.
  Types: `Socket :: socket(), Addrs :: [sockaddr_in()] | [sockaddr_in() | sockaddr_in6()], Action :: add | remove, Reason :: posix() | closed`.
  """.
  -spec bind(Socket, Addrs, Action) -> ok | {error, Reason}.

  -doc """
  Cancel an asynchronous call in progress.
  Types: `Socket :: socket(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: closed | invalid()`.
  """.
  -spec cancel(Socket, SelectInfo | CompletionInfo) -> ok | {error, Reason}.

  -doc """
  Cancel a socket monitor.
  """.
  -spec cancel_monitor(MRef :: reference()) -> boolean().

  -doc """
  Close a socket.
  Types: `Socket :: socket(), Reason :: posix() | closed | timeout`.
  """.
  -spec close(Socket) -> ok | {error, Reason}.

  -doc """
  Finalize a connect/3 operation.
  Types: `Reason :: posix() | closed | invalid()`.
  """.
  -spec connect(Socket :: socket()) -> ok | {error, Reason}.

  -doc """
  Equivalent to connect(Socket, SockAddr, infinity) or connect(Socket, SockAddrs, undefined, infinity).
  """.
  -spec connect(Socket :: socket(), SockAddr :: sockaddr() | [SockAddr :: term()]) -> ok | {error, Reason :: dynamic()}.

  -doc """
  Connect the socket to the given address(s).
  Types: `Socket :: socket(), SockAddrs :: [sockaddr_in()] | [sockaddr_in6()], TimeoutOrHandle :: infinity | Timeout | nowait | Handle, Timeout :: non_neg_integer(), Handle :: select_handle(), AssocId :: sctp_assoc_id(), Reason :: posix() | closed | invalid() | already; (Socket, SockAddr, Timeout :: infinity) -> ok | {error, Reason} when Socket :: socket(), SockAddr :: sockaddr(), Reason :: posix() | closed | invalid() | already | not_bound | {add_socket, posix()} | {update_connect_context, posix()}; (Socket, SockAddr, Timeout :: non_neg_integer()) -> ok | {error, Reason} when Socket :: socket(), SockAddr :: sockaddr(), Reason :: posix() | closed | invalid() | already | not_bound | timeout | {add_socket, posix()} | {update_connect_context, posix()}; (Socket, SockAddr, nowait | Handle) -> ok | {select, SelectInfo} | {completion, CompletionInfo} | {error, Reason} when Socket :: socket(), SockAddr :: sockaddr(), Handle :: select_handle() | completion_handle(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid() | already | not_bound | {add_socket, posix()} | {update_connect_context, posix()}`.
  """.
  -spec connect(Socket, SockAddrs, TimeoutOrHandle) -> {ok, AssocId} | {error, Reason}.

  -doc """
  Get the value of a socket option.
  """.
  -spec getopt(socket(), SocketOption :: {Level :: otp, Opt :: otp_socket_option()}) -> {ok, Value :: term()} | {error, invalid() | closed}; (socket(), SocketOption :: socket_option()) -> {ok, Value :: term()} | {error, posix() | invalid() | closed}.

  -doc """
  Get a socket option, with a specifier (extra input) OptValue.
  """.
  -spec getopt(Socket :: socket(), SocketOption :: {sctp, get_peer_addr_info}, OptValue :: #{assoc_id := sctp_assoc_id(), addr := sockaddr()}) -> {ok, Value :: sctp_peer_address_info()} | {error, posix() | invalid() | closed}; (Socket :: socket(), SocketOption :: {sctp, status}, OptValue :: #{assoc_id := sctp_assoc_id()}) -> {ok, Value :: sctp_status()} | {error, posix() | invalid() | closed}; (Socket :: socket(), Level :: level(), Opt :: term()) -> {ok, Value :: term()} | {error, posix() | invalid() | closed}.

  -doc """
  Get a "native" socket option.
  """.
  -spec getopt_native(socket(), SocketOption :: socket_option() | {Level :: level() | (NativeLevel :: integer()), NativeOpt :: integer()}, ValueType :: integer) -> {ok, Value :: integer()} | {error, posix() | invalid() | closed}; (socket(), SocketOption :: socket_option() | {Level :: level() | (NativeLevel :: integer()), NativeOpt :: integer()}, ValueType :: boolean) -> {ok, Value :: boolean()} | {error, posix() | invalid() | closed}; (socket(), SocketOption :: socket_option() | {Level :: level() | (NativeLevel :: integer()), NativeOpt :: integer()}, ValueSize :: non_neg_integer()) -> {ok, Value :: binary()} | {error, posix() | invalid() | closed}; (socket(), SocketOption :: socket_option() | {Level :: level() | (NativeLevel :: integer()), NativeOpt :: integer()}, ValueSpec :: binary()) -> {ok, Value :: binary()} | {error, posix() | invalid() | closed}.

  -doc """
  Print information to the erlang shell in table format for all sockets.
  """.
  -spec i() -> ok.

  -doc """
  Print information to the erlang shell in table format for all sockets.
  """.
  -spec i(InfoKeys :: info_keys()) -> ok; (Domain :: inet | inet6 | local) -> ok; (Proto :: sctp | tcp | udp) -> ok; (Type :: dgram | seqpacket | stream) -> ok.

  -doc """
  Print information to the erlang shell in table format for a selection of sockets.
  Types: `InfoKeys :: info_keys(); (Proto :: sctp | tcp | udp, InfoKeys) -> ok when InfoKeys :: info_keys(); (Type :: dgram | seqpacket | stream, InfoKeys) -> ok when InfoKeys :: info_keys()`.
  """.
  -spec i(Domain :: inet | inet6 | local, InfoKeys) -> ok.

  -doc """
  Get miscellaneous information about this socket library.
  """.
  -spec info() -> info().

  -doc """
  Get miscellaneous info about a socket.
  Types: `Socket :: socket()`.
  """.
  -spec info(Socket) -> socket_info().

  -doc """
  Set socket (device) parameters.
  Types: `Socket :: socket(), Reason :: posix() | closed; (Socket, GetRequest :: nread | nwrite | nspace) -> {ok, NumBytes :: non_neg_integer()} | {error, Reason} when Socket :: socket(), Reason :: posix() | closed; (Socket, GetRequest :: atmark) -> {ok, Available :: boolean()} | {error, Reason} when Socket :: socket(), Reason :: posix() | closed; (Socket, GetRequest :: tcp_info) -> {ok, Info :: map()} | {error, Reason} when Socket :: socket(), Reason :: posix() | closed`.
  """.
  -spec ioctl(Socket, GetRequest :: gifconf) -> {ok, IFConf :: [#{name := string, addr := sockaddr()}]} | {error, Reason}.

  -doc """
  Get or set socket (device) parameters.
  Types: `Socket :: socket(), GetRequest :: gifname | gifindex | gifaddr | gifdstaddr | gifbrdaddr | gifnetmask | gifhwaddr | genaddr | gifmtu | giftxqlen | gifflags | tcp_info, NameOrIndex :: string() | integer(), Result :: dynamic(), Reason :: posix() | closed; (Socket, SetRequest, Value) -> ok | {error, Reason} when Socket :: socket(), SetRequest :: rcvall, Value :: off | on | iplevel, Reason :: posix() | closed; (Socket, SetRequest, Value) -> ok | {error, Reason} when Socket :: socket(), SetRequest :: rcvall_igmpmcast | rcvall_mcast, Value :: off | on, Reason :: posix() | closed`.
  """.
  -spec ioctl(Socket, GetRequest, NameOrIndex) -> {ok, Result} | {error, Reason}.

  -doc """
  Set socket (device) parameters.
  Types: `Socket :: socket(), SetRequest :: sifflags | sifaddr | sifdstaddr | sifbrdaddr | sifnetmask | sifhwaddr | sifmtu | siftxqlen, Name :: string(), Value :: dynamic(), Reason :: posix() | closed`.
  """.
  -spec ioctl(Socket, SetRequest, Name, Value) -> ok | {error, Reason}.

  -doc """
  Check if a socket feature is supported.
  """.
  -spec is_supported(Key1 :: term()) -> boolean().

  -doc """
  Check if a socket feature is supported.
  """.
  -spec is_supported(Key1 :: term(), Key2 :: term()) -> boolean().

  -doc """
  Make a socket listen for connections.
  """.
  -spec listen(Socket :: socket()) -> ok | {error, Reason :: posix() | closed}.

  -doc """
  Make a socket listen for connections.
  Types: `Socket :: socket(), IsServer :: boolean(), Reason :: posix() | closed; (Socket, Backlog) -> ok | {error, Reason} when Socket :: socket(), Backlog :: pos_integer(), Reason :: posix() | closed`.
  """.
  -spec listen(Socket, IsServer) -> ok | {error, Reason}.

  -doc """
  Start a socket monitor.
  """.
  -spec monitor(Socket :: socket()) -> MonitorRef :: reference().

  -doc """
  Return the number of active sockets.
  """.
  -spec number_of() -> non_neg_integer().

  -doc """
  Equivalent to open(FD, #{}).
  """.
  -spec open(FD :: integer()) -> dynamic().

  -doc """
  Create a socket.
  Types: `FD :: integer(), Opts :: #{domain => domain() | integer(), type => type() | integer(), protocol => default | protocol() | integer(), dup => boolean(), debug => boolean(), use_registry => boolean()}, Socket :: socket(), Reason :: posix() | domain | type | protocol; (Domain, Type) -> {ok, Socket} | {error, Reason} when Domain :: domain(), Type :: type() | integer(), Socket :: socket(), Reason :: posix() | protocol`.
  """.
  -spec open(FD, Opts) -> {ok, Socket} | {error, Reason}.

  -doc """
  Create a socket.
  Types: `Domain :: domain() | integer(), Type :: type() | integer(), Opts :: map(), Protocol :: default | protocol() | integer(), Socket :: socket(), Reason :: posix() | protocol`.
  """.
  -spec open(Domain, Type, Opts | Protocol) -> {ok, Socket} | {error, Reason}.

  -doc """
  Create a socket.
  Types: `Domain :: domain() | integer(), Type :: type() | integer(), Protocol :: default | protocol() | integer(), Opts :: #{netns => string(), debug => boolean(), use_registry => boolean()}, Socket :: socket(), Reason :: posix() | protocol`.
  """.
  -spec open(Domain, Type, Protocol, Opts) -> {ok, Socket} | {error, Reason}.

  -doc """
  Branch off an association into a separate socket.
  Types: `Socket :: socket(), AssocId :: sctp_assoc_id(), NewSock :: socket(), InheritErrs :: [{SockOpt, get | set, Reason}], SockOpt :: socket_option(), Reason :: posix() | closed`.
  """.
  -spec peeloff(Socket, AssocId) -> {ok, NewSock} | {ok, NewSock, InheritErrs} | {error, Reason}.

  -doc """
  Branch off an association into a separate socket.
  Types: `Socket :: socket(), AssocId :: sctp_assoc_id(), InheritOpts :: [socket_option()], NewSock :: socket(), InheritErrs :: [{SockOpt, get | set, Reason}], SockOpt :: socket_option(), Reason :: posix() | closed`.
  """.
  -spec peeloff(Socket, AssocId, InheritOpts) -> {ok, NewSock} | {ok, NewSock, InheritErrs} | {error, Reason}.

  -doc """
  Return the remote address of a socket.
  Types: `SockAddr :: sockaddr_recv(), Reason :: posix() | closed`.
  """.
  -spec peername(Socket :: socket()) -> {ok, SockAddr} | {error, Reason}.

  -doc """
  Return the remote (peer) address(s) of an association of a socket.
  Types: `SockAddr :: sockaddr_recv(), Reason :: posix() | closed`.
  """.
  -spec peernames(Socket :: socket(), AssocId :: sctp_assoc_id()) -> {ok, [SockAddr]} | {error, Reason}.

  -doc """
  Equivalent to recv(Socket, 0, [], infinity).
  """.
  -spec recv(Socket :: socket()) -> dynamic().

  -doc """
  Receive data on a connected socket.
  """.
  -spec recv(Socket :: socket(), Flags :: [msg_flag() | integer()]) -> dynamic(); (Socket :: socket(), Length :: non_neg_integer()) -> dynamic().

  -doc """
  Receive data on a connected socket.
  Types: `Socket :: socket(), Flags :: [msg_flag() | integer()], TimeoutOrHandle :: timeout() | nowait | select_handle() | completion_handle(); (Socket :: socket(), Length :: non_neg_integer(), Flags :: [msg_flag() | integer()]) -> dynamic(); (Socket :: socket(), Length :: non_neg_integer(), TimeoutOrHandle) -> dynamic() when TimeoutOrHandle :: timeout() | nowait | select_handle() | completion_handle()`.
  """.
  -spec recv(Socket, Flags, TimeoutOrHandle) -> dynamic().

  -doc """
  Receive data on a connected socket.
  Types: `Socket :: socket(), Length :: non_neg_integer(), Flags :: [msg_flag() | integer()], Data :: binary(), Reason :: posix() | closed | invalid(); (Socket, Length, Flags, Timeout :: non_neg_integer()) -> {ok, Data} | {error, Reason} | {error, {Reason, Data}} when Socket :: socket(), Length :: non_neg_integer(), Flags :: [msg_flag() | integer()], Data :: binary(), Reason :: posix() | closed | invalid() | timeout; (Socket, Length, Flags, nowait | Handle) -> {ok, Data} | {select, SelectInfo} | {select, {SelectInfo, Data}} | {select_read, {SelectInfo, Data}} | {completion, CompletionInfo} | {error, Reason} when Socket :: socket(), Length :: non_neg_integer(), Flags :: [msg_flag() | integer()], Handle :: select_handle() | completion_handle(), Data :: binary(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid()`.
  """.
  -spec recv(Socket, Length, Flags, Timeout :: infinity) -> {ok, Data} | {error, Reason} | {error, {Reason, Data}}.

  -doc """
  Equivalent to recvfrom(Socket, 0, [], infinity).
  """.
  -spec recvfrom(Socket :: socket()) -> dynamic().

  -doc """
  Receive a message on a socket.
  """.
  -spec recvfrom(Socket :: socket(), Flags :: list()) -> dynamic(); (Socket :: socket(), BufSz :: non_neg_integer()) -> dynamic().

  -doc """
  Receive a message on a socket.
  Types: `TimeoutOrHandle :: timeout() | nowait | select_handle() | completion_handle()`.
  """.
  -spec recvfrom(Socket :: socket(), Flags :: [msg_flag() | integer()], TimeoutOrHandle :: dynamic()) -> dynamic(); (Socket :: socket(), BufSz :: non_neg_integer(), Flags :: [msg_flag() | integer()]) -> dynamic(); (Socket :: socket(), BufSz :: non_neg_integer(), TimeoutOrHandle) -> dynamic().

  -doc """
  Receive a message on a socket.
  Types: `Socket :: socket(), BufSz :: non_neg_integer(), Flags :: [msg_flag() | integer()], Source :: sockaddr_recv(), Data :: binary(), Reason :: posix() | closed | invalid(); (Socket, BufSz, Flags, Timeout :: non_neg_integer()) -> {ok, {Source, Data}} | {error, Reason} when Socket :: socket(), BufSz :: non_neg_integer(), Flags :: [msg_flag() | integer()], Source :: sockaddr_recv(), Data :: binary(), Reason :: posix() | closed | invalid() | timeout; (Socket, BufSz, Flags, nowait | Handle) -> {ok, {Source, Data}} | {select, SelectInfo} | {select_read, {SelectInfo, {Source, Data}}} | {completion, CompletionInfo} | {error, Reason} when Socket :: socket(), BufSz :: non_neg_integer(), Flags :: [msg_flag() | integer()], Handle :: select_handle() | completion_handle(), Source :: sockaddr_recv(), Data :: binary(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid()`.
  """.
  -spec recvfrom(Socket, BufSz, Flags, Timeout :: infinity) -> {ok, {Source, Data}} | {error, Reason}.

  -doc """
  Receive multiple messages on a socket.
  Types: `Socket :: socket(), VLen :: non_neg_integer(), BufSz :: non_neg_integer(), CtrlSz :: non_neg_integer(), Flags :: [msg_flag() | integer()], Msgs :: [msg_recv()], Reason :: posix() | closed | invalid(); (Socket, VLen, BufSz, CtrlSz, Flags, Timeout :: non_neg_integer()) -> {ok, Msgs} | {error, Reason} when Socket :: socket(), VLen :: non_neg_integer(), BufSz :: non_neg_integer(), CtrlSz :: non_neg_integer(), Flags :: [msg_flag() | integer()], Msgs :: [msg_recv()], Reason :: posix() | closed | invalid() | timeout; (Socket, VLen, BufSz, CtrlSz, Flags, nowait | Handle) -> {ok, Msgs} | {select, SelectInfo} | {select_read, {SelectInfo, Msgs}} | {completion, CompletionInfo} | {error, Reason} when Socket :: socket(), VLen :: non_neg_integer(), BufSz :: non_neg_integer(), CtrlSz :: non_neg_integer(), Handle :: select_handle() | completion_handle(), Flags :: [msg_flag() | integer()], Msgs :: [msg_recv()], SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid()`.
  """.
  -spec recvmmsg(Socket, VLen, BufSz, CtrlSz, Flags, Timeout :: infinity) -> {ok, Msgs} | {error, Reason}.

  -doc """
  Equivalent to recvmsg(Socket, 0, 0, [], infinity).
  """.
  -spec recvmsg(Socket :: socket()) -> dynamic().

  -doc """
  Receive a message on a socket.
  Types: `TimeoutOrHandle :: timeout() | nowait | Handle, Handle :: select_handle() | completion_handle()`.
  """.
  -spec recvmsg(Socket :: socket(), Flags :: list()) -> dynamic(); (Socket :: socket(), TimeoutOrHandle) -> dynamic().

  -doc """
  Receive a message on a socket.
  """.
  -spec recvmsg(Socket :: dynamic(), Flags :: list(), TimeoutOrHandle :: dynamic()) -> dynamic(); (Socket :: dynamic(), BufSz :: integer(), CtrlSz :: integer()) -> dynamic().

  -doc """
  Equivalent to recvmsg(Socket, BufSz, CtrlSz, [], TimeoutOrHandle).
  """.
  -spec recvmsg(Socket :: socket(), BufSz :: non_neg_integer(), CtrlSz :: non_neg_integer(), TimeoutOrHandle :: dynamic()) -> dynamic().

  -doc """
  Receive a message on a socket.
  Types: `Socket :: socket(), BufSz :: non_neg_integer(), CtrlSz :: non_neg_integer(), Flags :: [msg_flag() | integer()], Msg :: msg_recv(), Reason :: posix() | closed | invalid(); (Socket, BufSz, CtrlSz, Flags, Timeout :: non_neg_integer()) -> {ok, Msg} | {error, Reason} when Socket :: socket(), BufSz :: non_neg_integer(), CtrlSz :: non_neg_integer(), Flags :: [msg_flag() | integer()], Msg :: msg_recv(), Reason :: posix() | closed | invalid() | timeout; (Socket, BufSz, CtrlSz, Flags, nowait | Handle) -> {ok, Msg} | {select, SelectInfo} | {select_read, {SelectInfo, Msg}} | {completion, CompletionInfo} | {error, Reason} when Socket :: socket(), BufSz :: non_neg_integer(), CtrlSz :: non_neg_integer(), Handle :: select_handle() | completion_handle(), Flags :: [msg_flag() | integer()], Msg :: msg_recv(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid()`.
  """.
  -spec recvmsg(Socket, BufSz, CtrlSz, Flags, Timeout :: infinity) -> {ok, Msg} | {error, Reason}.

  -doc """
  Calculate the rest I/O vector after a partially successful sendv (CompletionStatus was {ok, Written}).
  Types: `Written :: non_neg_integer(), IOV :: erlang:iovec(), RestIOV :: erlang:iovec()`.
  """.
  -spec rest_iov(Written, IOV) -> RestIOV.

  -doc """
  Equivalent to send(Socket, Data, [], infinity).
  Types: `Socket :: socket(), Data :: iodata(), Result :: ok | {ok, RestData :: binary()} | {select, SelectInfo :: dynamic()} | {completion, CompletionInfo :: dynamic()} | {error, Reason :: dynamic()}`.
  """.
  -spec send(Socket, Data) -> Result.

  -doc """
  Send data on a connected socket.
  """.
  -spec send(Socket :: term(), Data :: term(), Cont :: tuple()) -> _; (Socket :: term(), Data :: term(), Flags :: list()) -> _; (Socket :: term(), Data :: term(), Timeout :: timeout()) -> _.

  -doc """
  Send data on a connected socket.
  Types: `Socket :: socket(), Data :: iodata(), Flags :: [msg_flag() | integer()], Cont :: select_info(), RestData :: binary(), Reason :: posix() | closed | invalid() | netname_deleted | too_many_cmds | eei(); (Socket, Data, Flags | Cont, Timeout :: non_neg_integer()) -> ok | {ok, RestData} | {error, Reason | timeout} | {error, {Reason | timeout, RestData}} when Socket :: socket(), Data :: iodata(), Flags :: [msg_flag() | integer()], Cont :: select_info(), RestData :: binary(), Reason :: posix() | closed | invalid() | netname_deleted | too_many_cmds | eei(); (Socket, Data, Flags | Cont, nowait | Handle) -> ok | {ok, RestData} | {select, SelectInfo} | {select, {SelectInfo, RestData}} | {completion, CompletionInfo} | {error, Reason} when Socket :: socket(), Data :: iodata(), Flags :: [msg_flag() | integer()], Cont :: select_info(), Handle :: select_handle() | completion_handle(), RestData :: binary(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid() | netname_deleted | too_many_cmds | eei()`.
  """.
  -spec send(Socket, Data, Flags | Cont, Timeout :: infinity) -> ok | {ok, RestData} | {error, Reason} | {error, {Reason, RestData}}.

  -doc """
  Send a file on a socket.
  Types: `Socket :: socket(), FileHandle :: file:fd(), Continuation :: select_info()`.
  """.
  -spec sendfile(Socket, FileHandle | Continuation) -> dynamic().

  -doc """
  Send a file on a socket.
  Types: `Socket :: socket(), FileHandle :: file:fd(), Continuation :: select_info(), Timeout :: infinity | non_neg_integer(), Handle :: nowait | select_handle()`.
  """.
  -spec sendfile(Socket, FileHandle | Continuation, Timeout | Handle) -> dynamic().

  -doc """
  Send a file on a socket.
  Types: `Socket :: socket(), FileHandle :: file:fd(), Continuation :: select_info(), Offset :: integer(), Count :: non_neg_integer()`.
  """.
  -spec sendfile(Socket, FileHandle | Continuation, Offset, Count) -> dynamic().

  -doc """
  Send a file on a socket.
  Types: `Socket :: socket(), FileHandle :: file:fd(), Continuation :: select_info(), Offset :: integer(), Count :: non_neg_integer(), BytesSent :: non_neg_integer(), Reason :: posix() | closed | invalid(); (Socket, FileHandle | Continuation, Offset, Count, Timeout :: non_neg_integer()) -> {ok, BytesSent} | {error, Reason} | {error, {Reason, BytesSent}} when Socket :: socket(), FileHandle :: file:fd(), Continuation :: select_info(), Offset :: integer(), Count :: non_neg_integer(), BytesSent :: non_neg_integer(), Reason :: posix() | closed | invalid() | timeout; (Socket, FileHandle | Continuation, Offset, Count, nowait | (SelectHandle :: select_handle())) -> {ok, BytesSent} | {select, SelectInfo} | {select, {SelectInfo, BytesSent}} | {error, Reason} when Socket :: socket(), FileHandle :: file:fd(), Continuation :: select_info(), Offset :: integer(), Count :: non_neg_integer(), BytesSent :: non_neg_integer(), SelectInfo :: select_info(), Reason :: posix() | closed | invalid()`.
  """.
  -spec sendfile(Socket, FileHandle | Continuation, Offset, Count, Timeout :: infinity) -> {ok, BytesSent} | {error, Reason} | {error, {Reason, BytesSent}}.

  -doc """
  Send multiple messages on a socket.
  Types: `Socket :: socket(), Msgs :: [msg_send()], Flags :: [msg_flag() | integer()], Rest :: [erlang:iovec()], Reason :: posix() | closed | invalid(); (Socket, Msgs, Flags, Timeout :: non_neg_integer()) -> ok | {ok, Rest} | {error, Reason | timeout} when Socket :: socket(), Msgs :: [msg_send()], Flags :: [msg_flag() | integer()], Rest :: [erlang:iovec()], Reason :: posix() | closed | invalid(); (Socket, Msgs, Flags, nowait | Handle) -> ok | {ok, Rest} | {select_write, {SelectInfo, SentCount}} | {select, SelectInfo} | {completion, CompletionInfo} | {error, Reason} when Socket :: socket(), Msgs :: [msg_send()], Flags :: [msg_flag() | integer()], Handle :: select_handle() | completion_handle(), Rest :: [erlang:iovec()], SentCount :: non_neg_integer(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid()`.
  """.
  -spec sendmmsg(Socket, Msgs, Flags, Timeout :: infinity) -> ok | {ok, Rest} | {error, Reason}.

  -doc """
  Equivalent to sendmsg(Socket, Msg, [], infinity).
  Types: `Socket :: socket(), Msg :: msg_send() | erlang:iovec(), Result :: dynamic()`.
  """.
  -spec sendmsg(Socket, Msg) -> Result.

  -doc """
  Send data and control messages on a socket.
  """.
  -spec sendmsg(Socket :: socket(), Msg :: msg_send(), Flags :: list()) -> dynamic(); (Socket :: socket(), Data :: msg_send() | erlang:iovec(), Cont :: select_info()) -> dynamic(); (Socket :: socket(), Msg :: msg_send(), Timeout :: infinity) -> dynamic().

  -doc """
  Send data and control messages on a socket.
  Types: `Socket :: socket(), Msg :: msg_send(), Flags :: [msg_flag() | integer()], RestData :: erlang:iovec(), Reason :: posix() | closed | invalid(); (Socket, Msg, Flags, Timeout :: non_neg_integer()) -> ok | {ok, RestData} | {error, Reason | timeout} | {error, {Reason | timeout, RestData}} when Socket :: socket(), Msg :: msg_send(), Flags :: [msg_flag() | integer()], RestData :: erlang:iovec(), Reason :: posix() | closed | invalid(); (Socket, Msg, Flags, nowait | Handle) -> ok | {ok, RestData} | {select, SelectInfo} | {select, {SelectInfo, RestData}} | {completion, CompletionInfo} | {error, Reason} | {error, {Reason, RestData}} when Socket :: socket(), Msg :: msg_send(), Flags :: [msg_flag() | integer()], Handle :: select_handle() | completion_handle(), RestData :: erlang:iovec(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid(); (Socket, Data, Cont, Timeout :: infinity) -> ok | {ok, RestData} | {error, Reason} | {error, {Reason, RestData}} when Socket :: socket(), Data :: msg_send() | erlang:iovec(), Cont :: select_info(), RestData :: erlang:iovec(), Reason :: posix() | closed | invalid(); (Socket, Data, Cont, Timeout :: non_neg_integer()) -> ok | {ok, RestData} | {error, Reason | timeout} | {error, {Reason | timeout, RestData}} when Socket :: socket(), Data :: msg_send() | erlang:iovec(), Cont :: select_info(), RestData :: erlang:iovec(), Reason :: posix() | closed | invalid(); (Socket, Data, Cont, nowait | Handle) -> ok | {ok, RestData} | {select, SelectInfo} | {select, {SelectInfo, RestData}} | {completion, CompletionInfo} | {error, Reason} | {error, {Reason, RestData}} when Socket :: socket(), Data :: msg_send() | erlang:iovec(), Cont :: select_info(), Handle :: select_handle(), RestData :: erlang:iovec(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid()`.
  """.
  -spec sendmsg(Socket, Msg, Flags, Timeout :: infinity) -> ok | {ok, RestData} | {error, Reason} | {error, {Reason, RestData}}.

  -doc """
  Send data on a socket.
  Types: `Cont :: select_info(), Dest :: sockaddr(), Result :: ok | {ok, RestData} | {error, Reason} | {error, {Reason, RestData}}, RestData :: binary(), Reason :: posix() | closed | invalid()`.
  """.
  -spec sendto(Socket :: socket(), Data :: iodata(), Cont | Dest) -> Result.

  -doc """
  Send data on a socket.
  """.
  -spec sendto(Socket :: socket(), Data :: iodata(), Dest :: sockaddr(), Flags :: [msg_flag() | integer()]) -> dynamic(); (Socket :: socket(), Data :: iodata(), Cont :: select_info(), Timeout :: timeout() | nowait | (Handle :: select_handle())) -> dynamic(); (Socket :: socket(), Data :: iodata(), Dest :: sockaddr(), Timeout :: timeout() | nowait | (Handle :: select_handle() | completion_handle())) -> dynamic().

  -doc """
  Send data on a socket.
  Types: `Socket :: socket(), Data :: iodata(), Dest :: sockaddr(), Flags :: [msg_flag() | integer()], RestData :: binary(), Reason :: posix() | closed | invalid(); (Socket, Data, Dest, Flags, Timeout :: non_neg_integer()) -> ok | {ok, RestData} | {error, Reason | timeout} | {error, {Reason | timeout, RestData}} when Socket :: socket(), Data :: iodata(), Dest :: sockaddr(), Flags :: [msg_flag() | integer()], RestData :: binary(), Reason :: posix() | closed | invalid(); (Socket, Data, Dest, Flags, nowait | Handle) -> ok | {ok, RestData} | {select, SelectInfo} | {select, {SelectInfo, RestData}} | {completion, CompletionInfo} | {error, Reason} when Socket :: socket(), Data :: iodata(), Dest :: sockaddr(), Flags :: [msg_flag() | integer()], Handle :: select_handle() | completion_handle(), RestData :: binary(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid()`.
  """.
  -spec sendto(Socket, Data, Dest, Flags, Timeout :: infinity) -> ok | {ok, RestData} | {error, Reason} | {error, {Reason, RestData}}.

  -doc """
  Equivalent to sendv(Socket, IOV, infinity).
  Types: `Socket :: socket(), IOV :: erlang:iovec(), RestIOV :: erlang:iovec(), Reason :: posix() | closed | invalid()`.
  """.
  -spec sendv(Socket, IOV) -> ok | {ok, RestIOV} | {error, Reason} | {error, {Reason, RestIOV}}.

  -doc """
  Send erlang:iovec/0 data on a connected socket.
  Types: `Socket :: socket(), IOV :: erlang:iovec(), RestIOV :: erlang:iovec(), Reason :: posix() | closed | invalid(); (Socket, IOV, Timeout :: non_neg_integer()) -> ok | {ok, RestIOV} | {error, Reason} | {error, {Reason, RestIOV}} when Socket :: socket(), IOV :: erlang:iovec(), RestIOV :: erlang:iovec(), Reason :: posix() | closed | invalid() | timeout; (Socket, IOV, nowait | Handle) -> ok | {ok, RestIOV} | {select, SelectInfo} | {select, {SelectInfo, RestIOV}} | {completion, CompletionInfo} | {completion, {CompletionInfo, RestIOV}} | {error, Reason} | {error, {Reason, RestIOV}} when Socket :: socket(), IOV :: erlang:iovec(), Handle :: select_handle() | completion_handle(), RestIOV :: erlang:iovec(), SelectInfo :: select_info(), CompletionInfo :: completion_info(), Reason :: posix() | closed | invalid(); (Socket, IOV, Cont) -> ok | {ok, RestIOV} | {error, Reason} | {error, {Reason, RestIOV}} when Socket :: socket(), IOV :: erlang:iovec(), Cont :: select_info(), RestIOV :: erlang:iovec(), Reason :: posix() | closed | invalid()`.
  """.
  -spec sendv(Socket, IOV, Timeout :: infinity) -> ok | {ok, RestIOV} | {error, Reason} | {error, {Reason, RestIOV}}.

  -doc """
  Send data on a connected socket, continuation.
  Types: `Socket :: socket(), IOV :: erlang:iovec(), Cont :: select_info(), RestIOV :: erlang:iovec(), Reason :: posix() | closed | invalid(); (Socket, IOV, Cont, Timeout :: non_neg_integer()) -> ok | {ok, RestIOV} | {error, Reason} | {error, {Reason | RestIOV}} when Socket :: socket(), IOV :: erlang:iovec(), Cont :: select_info(), RestIOV :: erlang:iovec(), Reason :: posix() | closed | invalid() | timeout; (Socket, IOV, Cont, nowait | SelectHandle) -> ok | {ok, RestIOV} | {select, SelectInfo} | {select, {SelectInfo, RestIOV}} | {error, Reason} | {error, {Reason, RestIOV}} when Socket :: socket(), IOV :: erlang:iovec(), Cont :: select_info(), SelectHandle :: select_handle(), RestIOV :: erlang:iovec(), SelectInfo :: select_info(), Reason :: posix() | closed | invalid()`.
  """.
  -spec sendv(Socket, IOV, Cont, Timeout :: infinity) -> ok | {ok, RestIOV} | {error, Reason} | {error, {Reason, RestIOV}}.

  -doc """
  Set a socket option.
  Types: `Socket :: socket(), SocketOption :: {Level :: otp, Opt :: otp_socket_option()}, Value :: dynamic(); (Socket, SocketOption, Value) -> ok | {error, posix() | invalid() | closed} when Socket :: socket(), SocketOption :: socket_option(), Value :: dynamic()`.
  """.
  -spec setopt(Socket, SocketOption, Value) -> ok | {error, invalid() | closed}.

  -doc """
  Set a socket option (backwards compatibility function).
  """.
  -spec setopt(socket(), Level :: term(), Opt :: term(), Value :: term()) -> _.

  -doc """
  Set a "native" socket option.
  Types: `Socket :: socket(), Option :: socket_option() | {Level, NativeOpt} | {NativeLevel, NativeOpt}, Value :: native_value(), Level :: level(), NativeLevel :: integer(), NativeOpt :: integer()`.
  """.
  -spec setopt_native(Socket, Option, Value) -> ok | {error, posix() | invalid() | closed}.

  -doc """
  Shut down all or part of a full-duplex connection.
  Types: `Socket :: socket(), How :: read | write | read_write, Reason :: posix() | closed`.
  """.
  -spec shutdown(Socket, How) -> ok | {error, Reason}.

  -doc """
  Get the socket's address.
  Types: `SockAddr :: sockaddr_recv(), Reason :: posix() | closed`.
  """.
  -spec sockname(Socket :: socket()) -> {ok, SockAddr} | {error, Reason}.

  -doc """
  Get the socket's address.
  Types: `SockAddr :: sockaddr_recv(), Reason :: posix() | closed`.
  """.
  -spec socknames(Socket :: socket(), AssocId :: sctp_assoc_id()) -> {ok, [SockAddr]} | {error, Reason}.

  -doc """
  Retrieve information about what socket features the module and the platform supports.
  """.
  -spec supports() -> [{Key1 :: term(), boolean() | [{Key2 :: term(), boolean() | [{Key3 :: term(), boolean()}]}]}].

  -doc """
  Retrieve information about what socket features the module and the platform supports.
  """.
  -spec supports(Key1 :: term()) -> [{Key2 :: term(), boolean() | [{Key3 :: term(), boolean()}]}].

  -doc """
  Retrieve information about what socket features the module and the platform supports.
  """.
  -spec supports(Key1 :: term(), Key2 :: term()) -> [{Key3 :: term(), boolean()}].

  -doc """
  Set the global use_registry option default value.
  """.
  -spec use_registry(D :: boolean()) -> ok.

  -doc """
  Return a list of all known sockets.
  """.
  -spec which_sockets() -> [socket()].

  -doc """
  Return a filtered list of known sockets.
  Types: `FilterRule :: inet | inet6 | local | stream | dgram | seqpacket | sctp | tcp | udp | pid() | fun((socket_info()) -> boolean())`.
  """.
  -spec which_sockets(FilterRule) -> [socket()].
