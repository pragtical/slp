-doc """
Erlang/OTP ssh module. Call its exports as `ssh:Function(Args)`.
""".
-module(ssh).

  -doc """
  Closes an SSH connection.
  Types: `ConnectionRef :: connection_ref()`.
  """.
  -spec close(ConnectionRef) -> ok | {error, term()}.

  -doc """
  Equivalent to connect/4.
  Types: `OpenTcpSocket :: open_socket(), Options :: client_options()`.
  """.
  -spec connect(OpenTcpSocket, Options) -> {ok, connection_ref()} | {error, term()}.

  -doc """
  Equivalent to connect/4.
  """.
  -spec connect(open_socket(), client_options(), timeout()) -> {ok, connection_ref()} | {error, term()}; (host(), inet:port_number(), client_options()) -> {ok, connection_ref()} | {error, term()}.

  -doc """
  Connects to an SSH server at the Host on Port.
  Types: `Host :: host(), Port :: inet:port_number(), Options :: client_options(), NegotiationTimeout :: timeout()`.
  """.
  -spec connect(Host, Port, Options, NegotiationTimeout) -> {ok, connection_ref()} | {error, term()}.

  -doc """
  Equivalent to connection_info/2.
  Types: `ConnectionRef :: connection_ref(), InfoTupleList :: [InfoTuple], InfoTuple :: connection_info_tuple()`.
  """.
  -spec connection_info(ConnectionRef) -> InfoTupleList | {error, term()}.

  -doc """
  Returns information about a connection intended for e.g debugging or logging.
  Types: `ConnectionRef :: connection_ref(), ItemList :: [Item], Item :: client_version | server_version | user | peer | sockname | options | algorithms | sockname, InfoTupleList :: [InfoTuple], InfoTuple :: connection_info_tuple()`.
  """.
  -spec connection_info(ConnectionRef, ItemList | Item) -> InfoTupleList | InfoTuple | {error, term()}.

  -doc """
  Equivalent to daemon/3.
  """.
  -spec daemon(inet:port_number()) -> {ok, daemon_ref()} | {error, term()}.

  -doc """
  Equivalent to daemon/3.
  """.
  -spec daemon(inet:port_number() | open_socket(), daemon_options()) -> {ok, daemon_ref()} | {error, term()}.

  -doc """
  Starts a server listening for SSH connections on the given port. If the Port is 0, a random free port is selected. See daemon_info/1 about how to find the selected port number.
  """.
  -spec daemon(any | inet:ip_address(), inet:port_number(), daemon_options()) -> {ok, daemon_ref()} | {error, term()}; (socket, open_socket(), daemon_options()) -> {ok, daemon_ref()} | {error, term()}.

  -doc """
  Equivalent to daemon_info/2.
  Types: `DaemonRef :: daemon_ref(), InfoTupleList :: [InfoTuple], InfoTuple :: daemon_info_tuple()`.
  """.
  -spec daemon_info(DaemonRef) -> {ok, InfoTupleList} | {error, bad_daemon_ref}.

  -doc """
  Returns information about a daemon intended for e.g debugging or logging.
  Types: `DaemonRef :: daemon_ref(), ItemList :: [Item], Item :: ip | port | profile | options, InfoTupleList :: [InfoTuple], InfoTuple :: daemon_info_tuple()`.
  """.
  -spec daemon_info(DaemonRef, ItemList | Item) -> InfoTupleList | InfoTuple | {error, bad_daemon_ref}.

  -doc """
  Replaces the options in a running daemon with the options in NewUserOptions. Only connections established after this call are affected, already established connections are not.
  Types: `DaemonRef :: daemon_ref(), NewUserOptions :: daemon_options()`.
  """.
  -spec daemon_replace_options(DaemonRef, NewUserOptions) -> {ok, daemon_ref()} | {error, term()}.

  -doc """
  Returns a key-value list, where the keys are the different types of algorithms and the values are the algorithms themselves.
  """.
  -spec default_algorithms() -> algs_list().

  -doc """
  Get tcp socket option values of the tcp-socket below an ssh connection.
  Types: `ConnectionRef :: connection_ref(), SocketGetOptions :: [gen_tcp:option_name()]`.
  """.
  -spec get_sock_opts(ConnectionRef, SocketGetOptions) -> ok | {error, inet:posix()}.

  -doc """
  Equivalent to hostkey_fingerprint/2.
  """.
  -spec hostkey_fingerprint(public_key:public_key()) -> string().

  -doc """
  hostkey_fingerprint([DigestType], HostKey) -> [string()]hostkey_fingerprint(DigestType, HostKey) -> string()
  Types: `TypeOrTypes :: public_key:digest_type() | [public_key:digest_type()], Key :: public_key:public_key(), StringOrString :: string() | [string()]`.
  """.
  -spec hostkey_fingerprint(TypeOrTypes, Key) -> StringOrString.

  -doc """
  Sets tcp socket options on the tcp-socket below an ssh connection.
  Types: `ConnectionRef :: connection_ref(), SocketOptions :: [gen_tcp:option()]`.
  """.
  -spec set_sock_opts(ConnectionRef, SocketOptions) -> ok | {error, inet:posix()}.

  -doc """
  Equivalent to shell/3.
  """.
  -spec shell(open_socket() | host() | connection_ref()) -> _.

  -doc """
  Equivalent to shell/3.
  """.
  -spec shell(open_socket() | host(), client_options()) -> _.

  -doc """
  Connects to an SSH server at Host and Port (defaults to 22) and starts an interactive shell on that remote host.
  Types: `Host :: host(), Port :: inet:port_number(), Options :: client_options()`.
  """.
  -spec shell(Host, Port, Options) -> _.

  -doc """
  Equivalent to start/1.
  """.
  -spec start() -> ok | {error, term()}.

  -doc """
  Utility function that starts the applications crypto, public_key, and ssh. Default type is temporary. For more information, see the application manual page in Kernel.
  Types: `Type :: permanent | transient | temporary`.
  """.
  -spec start(Type) -> ok | {error, term()}.

  -doc """
  Stops the ssh application. For more information, see the application manual page in Kernel.
  """.
  -spec stop() -> ok | {error, term()}.

  -doc """
  Equivalent to stop_daemon/3.
  """.
  -spec stop_daemon(DaemonRef :: daemon_ref()) -> ok.

  -doc """
  Equivalent to stop_daemon/3.
  """.
  -spec stop_daemon(inet:ip_address(), inet:port_number()) -> ok.

  -doc """
  Stops the listener and all connections started by the listener.
  """.
  -spec stop_daemon(any | inet:ip_address(), inet:port_number(), atom()) -> ok.

  -doc """
  Equivalent to stop_listener/3.
  """.
  -spec stop_listener(daemon_ref()) -> ok.

  -doc """
  Equivalent to stop_listener/3.
  """.
  -spec stop_listener(inet:ip_address(), inet:port_number()) -> ok.

  -doc """
  Stops the listener, but leaves existing connections started by the listener operational.
  """.
  -spec stop_listener(any | inet:ip_address(), inet:port_number(), term()) -> ok.

  -doc """
  Equivalent to tcpip_tunnel_from_server/6.
  Types: `ConnectionRef :: connection_ref(), ListenHost :: host(), ListenPort :: inet:port_number(), ConnectToHost :: host(), ConnectToPort :: inet:port_number(), TrueListenPort :: inet:port_number()`.
  """.
  -spec tcpip_tunnel_from_server(ConnectionRef, ListenHost, ListenPort, ConnectToHost, ConnectToPort) -> {ok, TrueListenPort} | {error, term()}.

  -doc """
  Asks the remote server of ConnectionRef to listen to ListenHost:ListenPort. When someone connects that address, the connection is forwarded in an encrypted channel from the server to the client. The client (that is, at the node that calls this function) then connects to ConnectToHost:ConnectToPort.
  Types: `ConnectionRef :: connection_ref(), ListenHost :: host(), ListenPort :: inet:port_number(), ConnectToHost :: host(), ConnectToPort :: inet:port_number(), Timeout :: timeout(), TrueListenPort :: inet:port_number()`.
  """.
  -spec tcpip_tunnel_from_server(ConnectionRef, ListenHost, ListenPort, ConnectToHost, ConnectToPort, Timeout) -> {ok, TrueListenPort} | {error, term()}.

  -doc """
  Equivalent to tcpip_tunnel_to_server/6.
  Types: `ConnectionRef :: connection_ref(), ListenHost :: host(), ListenPort :: inet:port_number(), ConnectToHost :: host(), ConnectToPort :: inet:port_number(), TrueListenPort :: inet:port_number()`.
  """.
  -spec tcpip_tunnel_to_server(ConnectionRef, ListenHost, ListenPort, ConnectToHost, ConnectToPort) -> {ok, TrueListenPort} | {error, term()}.

  -doc """
  Tells the local client to listen to ListenHost:ListenPort. When someone connects to that address, the connection is forwarded in an encrypted channel to the peer server of ConnectionRef. That server then connects to ConnectToHost:ConnectToPort.
  Types: `ConnectionRef :: connection_ref(), ListenHost :: host(), ListenPort :: inet:port_number(), ConnectToHost :: host(), ConnectToPort :: inet:port_number(), Timeout :: timeout(), TrueListenPort :: inet:port_number()`.
  """.
  -spec tcpip_tunnel_to_server(ConnectionRef, ListenHost, ListenPort, ConnectToHost, ConnectToPort, Timeout) -> {ok, TrueListenPort} | {error, term()}.
