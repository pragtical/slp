-doc """
Erlang/OTP ssl module. Call its exports as `ssl:Function(Args)`.
""".
-module(ssl).

  -doc """
  Make Deferred suites become the least preferred suites.
  Types: `Deferred :: ciphers() | cipher_filters(), Suites :: ciphers()`.
  """.
  -spec append_cipher_suites(Deferred, Suites) -> ciphers().

  -doc """
  Lists all available cipher suites corresponding to Description.
  Types: `Description :: default | all | exclusive | anonymous | exclusive_anonymous, Version :: protocol_version()`.
  """.
  -spec cipher_suites(Description, Version) -> ciphers().

  -doc """
  Equivalent to cipher_suites/2, but lists RFC or OpenSSL string names instead of erl_cipher_suite().
  Types: `Description :: default | all | exclusive | anonymous | exclusive_anonymous, Version :: protocol_version(), StringType :: rfc | openssl`.
  """.
  -spec cipher_suites(Description, Version, StringType) -> [string()].

  -doc """
  Clears the PEM cache.
  """.
  -spec clear_pem_cache() -> ok.

  -doc """
  Closes a TLS/DTLS connection.
  Types: `SslSocket :: sslsocket(), Reason :: any()`.
  """.
  -spec close(SslSocket) -> ok | {error, Reason}.

  -doc """
  Closes or downgrades a TLS connection.
  Types: `SslSocket :: sslsocket(), How :: timeout() | {NewController :: pid(), timeout()}, Data :: binary(), Reason :: any()`.
  """.
  -spec close(SslSocket, How) -> ok | {ok, port()} | {ok, port(), Data} | {error, Reason}.

  -doc """
  Equivalent to connect(TCPSocket, TLSOptions, infinity).
  Types: `TCPSocket :: socket(), TLSOptions :: [tls_client_option()], Reason :: closed | {options, any()} | error_alert() | reason()`.
  """.
  -spec connect(TCPSocket, TLSOptions) -> {ok, sslsocket()} | {error, Reason}.

  -doc """
  Opens a TLS/DTLS connection.
  Types: `TCPSocketOrHost :: socket() | host(), TLSOptionsOrPort :: [tls_client_option()] | inet:port_number(), TimeoutOrTLSOptions :: [tls_client_option()] | timeout(), Reason :: closed | timeout | {options, any()} | error_alert() | reason()`.
  """.
  -spec connect(TCPSocketOrHost, TLSOptionsOrPort, TimeoutOrTLSOptions) -> {ok, sslsocket()} | {ok, sslsocket(), Ext :: protocol_extensions()} | {error, Reason}.

  -doc """
  Opens a TLS/DTLS connection to Host, Port.
  Types: `Host :: host(), Port :: inet:port_number(), TLSOptions :: [tls_client_option()], Timeout :: timeout(), Reason :: closed | timeout | {options, any()} | error_alert() | reason()`.
  """.
  -spec connect(Host, Port, TLSOptions, Timeout) -> {ok, sslsocket()} | {ok, sslsocket(), Ext :: protocol_extensions()} | {error, Reason}.

  -doc """
  Returns the most relevant information about the connection.
  Types: `SslSocket :: sslsocket(), Result :: connection_info()`.
  """.
  -spec connection_information(SslSocket) -> {ok, Result} | {error, reason()}.

  -doc """
  Returns the requested information items about the connection if they are defined.
  Types: `SslSocket :: sslsocket(), Items :: connection_info_keys(), Result :: connection_info()`.
  """.
  -spec connection_information(SslSocket, Items) -> {ok, Result} | {error, reason()}.

  -doc """
  Assigns a new controlling process to the SSL socket.
  Types: `SslSocket :: sslsocket(), NewController :: pid(), Reason :: any()`.
  """.
  -spec controlling_process(SslSocket, NewController) -> ok | {error, Reason}.

  -doc """
  Returns a list of all supported elliptic curves, including legacy curves, for all TLS/DTLS versions prior to TLS-1.3.
  Types: `NamedCurves :: [named_curve()]`.
  """.
  -spec eccs() -> NamedCurves.

  -doc """
  Returns the elliptic curves supported by default for Version.
  Types: `Version :: 'tlsv1.2' | 'tlsv1.1' | tlsv1 | 'dtlsv1.2' | dtlsv1, NamedCurves :: [named_curve()]`.
  """.
  -spec eccs(Version) -> NamedCurves.

  -doc """
  Equivalent to export_key_materials(TLSSocket, Labels, Contexts, WantedLengths, true).
  Types: `SslSocket :: sslsocket(), Labels :: [binary()], Contexts :: [binary() | no_context], WantedLengths :: [non_neg_integer()], ExportKeyMaterials :: [binary()]`.
  """.
  -spec export_key_materials(SslSocket, Labels, Contexts, WantedLengths) -> {ok, ExportKeyMaterials} | {error, reason()}.

  -doc """
  Uses a Pseudo-Random Function (PRF prior to TLS-1.3) or a Key Derivation Function (HKDF in TLS-1.3) for a TLS connection to generate and export keying materials.
  Types: `SslSocket :: sslsocket(), Labels :: [binary()], Contexts :: [binary() | no_context], WantedLengths :: [non_neg_integer()], ConsumeSecret :: boolean(), ExportKeyMaterials :: [binary()]`.
  """.
  -spec export_key_materials(SslSocket, Labels, Contexts, WantedLengths, ConsumeSecret) -> {ok, ExportKeyMaterials} | {error, exporter_master_secret_already_consumed | bad_input}.

  -doc """
  Removes cipher suites if any of the filter functions returns false for any part of the cipher suite.
  Types: `Suites :: ciphers(), Filters :: cipher_filters(), Ciphers :: ciphers()`.
  """.
  -spec filter_cipher_suites(Suites, Filters) -> Ciphers.

  -doc """
  Presents the error returned by an SSL function as a printable string.
  Types: `Error :: {error, reason()} | reason(), ReasonStr :: string()`.
  """.
  -spec format_error(Error) -> ReasonStr.

  -doc """
  Gets the values of the specified socket options.
  Types: `SslSocket :: sslsocket(), OptionNames :: [gen_tcp:option_name()]`.
  """.
  -spec getopts(SslSocket, OptionNames) -> {ok, [gen_tcp:option()]} | {error, reason()}.

  -doc """
  Get statistics for the underlying socket.
  Types: `SslSocket :: sslsocket(), OptionValues :: [{inet:stat_option(), integer()}]`.
  """.
  -spec getstat(SslSocket) -> {ok, OptionValues} | {error, inet:posix()}.

  -doc """
  Get one or more statistic values for the underlying socket.
  Types: `SslSocket :: sslsocket(), Options :: [inet:stat_option()], OptionValues :: [{inet:stat_option(), integer()}]`.
  """.
  -spec getstat(SslSocket, Options) -> {ok, OptionValues} | {error, inet:posix()}.

  -doc """
  Returns all supported groups in TLS 1.3.
  """.
  -spec groups() -> [group()].

  -doc """
  Returns default supported groups in TLS 1.3.
  Types: `Description :: default`.
  """.
  -spec groups(Description) -> [group()].

  -doc """
  Equivalent to handshake(HsSocket, infinity).
  Types: `HsSocket :: sslsocket(), SslSocket :: sslsocket(), Ext :: protocol_extensions(), Reason :: closed | timeout | error_alert()`.
  """.
  -spec handshake(HsSocket) -> {ok, SslSocket} | {ok, SslSocket, Ext} | {error, Reason}.

  -doc """
  Performs the TLS/DTLS server-side handshake.
  Types: `HsSocket :: sslsocket(), OptionsOrTimeout :: timeout() | [server_option()], SslSocket :: sslsocket(), Ext :: protocol_extensions(), Reason :: closed | timeout | error_alert()`.
  """.
  -spec handshake(HsSocket, OptionsOrTimeout) -> {ok, SslSocket} | {ok, SslSocket, Ext} | {error, Reason}.

  -doc """
  Performs the TLS/DTLS server-side handshake.
  Types: `Socket :: socket() | sslsocket(), SslSocket :: sslsocket(), Options :: [server_option() | common_option()], Timeout :: timeout(), Ext :: protocol_extensions(), Reason :: closed | timeout | {options, any()} | error_alert()`.
  """.
  -spec handshake(Socket, Options, Timeout) -> {ok, SslSocket} | {ok, SslSocket, Ext} | {error, Reason}.

  -doc """
  Cancel the handshake with a fatal USER_CANCELED alert.
  """.
  -spec handshake_cancel(#sslsocket{socket_handle :: term(), connection_handler :: term(), payload_sender :: term(), transport_cb :: term(), connection_cb :: term(), tab :: term(), listener_config :: term()}) -> any().

  -doc """
  Equivalent to handshake_continue(HsSocket, Options, infinity).
  Types: `HsSocket :: sslsocket(), Options :: [client_option() | server_option() | common_option()], SslSocket :: sslsocket(), Reason :: closed | timeout | error_alert()`.
  """.
  -spec handshake_continue(HsSocket, Options) -> {ok, SslSocket} | {error, Reason}.

  -doc """
  Continue the TLS handshake, possibly with new, additional, or changed options.
  Types: `HsSocket :: sslsocket(), Options :: [client_option() | server_option() | common_option()], Timeout :: timeout(), SslSocket :: sslsocket(), Reason :: closed | timeout | error_alert()`.
  """.
  -spec handshake_continue(HsSocket, Options, Timeout) -> {ok, SslSocket} | {error, Reason}.

  -doc """
  Creates an SSL listen socket.
  Types: `Port :: inet:port_number(), Options :: [tls_server_option()], ListenSocket :: sslsocket(), Reason :: {options, any()} | reason()`.
  """.
  -spec listen(Port, Options) -> {ok, ListenSocket} | {error, Reason}.

  -doc """
  Returns the protocol negotiated through ALPN or NPN extensions.
  Types: `SslSocket :: sslsocket(), Protocol :: binary(), Reason :: protocol_not_negotiated | closed`.
  """.
  -spec negotiated_protocol(SslSocket) -> {ok, Protocol} | {error, Reason}.

  -doc """
  The peer certificate is returned as a DER-encoded binary.
  Types: `SslSocket :: sslsocket(), Cert :: public_key:der_encoded()`.
  """.
  -spec peercert(SslSocket) -> {ok, Cert} | {error, reason()}.

  -doc """
  Returns the address and port number of the peer.
  Types: `SslSocket :: sslsocket(), Address :: inet:ip_address(), Port :: inet:port_number()`.
  """.
  -spec peername(SslSocket) -> {ok, {Address, Port}} | {error, reason()}.

  -doc """
  Make Preferred suites become the most preferred suites.
  Types: `Preferred :: ciphers() | cipher_filters(), Suites :: ciphers()`.
  """.
  -spec prepend_cipher_suites(Preferred, Suites) -> ciphers().

  -doc """
  Uses the Pseudo-Random Function (PRF) of a TLS session to generate extra key material.
  Types: `SslSocket :: sslsocket(), Secret :: binary() | master_secret, Label :: binary(), Seed :: [binary() | prf_random()], WantedLength :: non_neg_integer()`.
  """.
  -spec prf(SslSocket, Secret, Label, Seed, WantedLength) -> {ok, binary()} | {error, reason()}.

  -doc """
  Equivalent to recv(Socket, Length, infinity).
  Types: `SslSocket :: sslsocket(), Length :: non_neg_integer(), Data :: binary() | list() | HttpPacket, HttpPacket :: any()`.
  """.
  -spec recv(SslSocket, Length) -> {ok, Data} | {error, reason()}.

  -doc """
  Receives a packet from a socket in passive mode.
  Types: `SslSocket :: sslsocket(), Length :: non_neg_integer(), Data :: binary() | list() | HttpPacket, Timeout :: timeout(), HttpPacket :: any()`.
  """.
  -spec recv(SslSocket, Length, Timeout) -> {ok, Data} | {error, reason()}.

  -doc """
  Initiates a new handshake.
  Types: `SslSocket :: sslsocket()`.
  """.
  -spec renegotiate(SslSocket) -> ok | {error, reason()}.

  -doc """
  Writes Data to SslSocket.
  Types: `SslSocket :: sslsocket(), Data :: iodata()`.
  """.
  -spec send(SslSocket, Data) -> ok | {error, reason()}.

  -doc """
  Sets options according to Options for socket SslSocket.
  Types: `SslSocket :: sslsocket(), Options :: [gen_tcp:option()]`.
  """.
  -spec setopts(SslSocket, Options) -> ok | {error, reason()}.

  -doc """
  Immediately closes a socket in one or two directions.
  Types: `SslSocket :: sslsocket(), How :: read | write | read_write`.
  """.
  -spec shutdown(SslSocket, How) -> ok | {error, reason()}.

  -doc """
  Lists all available signature algorithms corresponding to Description.
  Types: `Description :: default | all | exclusive, Version :: 'tlsv1.3' | 'tlsv1.2' | 'dtlsv1.2'`.
  """.
  -spec signature_algs(Description, Version) -> signature_algs().

  -doc """
  Returns the local address and port number of socket SslSocket.
  Types: `SslSocket :: sslsocket(), Address :: inet:ip_address(), Port :: inet:port_number()`.
  """.
  -spec sockname(SslSocket) -> {ok, {Address, Port}} | {error, reason()}.

  -doc """
  Equivalent to start(temporary).
  """.
  -spec start() -> ok | {error, reason()}.

  -doc """
  Starts the SSL application.
  """.
  -spec start(permanent | transient | temporary) -> ok | {error, reason()}.

  -doc """
  Stops the SSL application.
  """.
  -spec stop() -> ok.

  -doc """
  Converts an RFC or OpenSSL name string to an erl_cipher_suite/0
  Types: `CipherSuiteName :: string()`.
  """.
  -spec str_to_suite(CipherSuiteName) -> erl_cipher_suite() | {error, {not_recognized, CipherSuiteName}}.

  -doc """
  Converts an erl_cipher_suite() value to an OpenSSL name string.
  Types: `CipherSuite :: erl_cipher_suite()`.
  """.
  -spec suite_to_openssl_str(CipherSuite) -> string().

  -doc """
  Converts an erl_cipher_suite() value to an RFC name string.
  Types: `CipherSuite :: erl_cipher_suite()`.
  """.
  -spec suite_to_str(CipherSuite) -> string().

  -doc """
  Equivalent to transport_accept(ListenSocket, infinity).
  Types: `ListenSocket :: sslsocket(), SslSocket :: sslsocket(), Reason :: reason()`.
  """.
  -spec transport_accept(ListenSocket) -> {ok, SslSocket} | {error, Reason}.

  -doc """
  Accepts an incoming connection request on a listen socket.
  Types: `ListenSocket :: sslsocket(), Timeout :: timeout(), SslSocket :: sslsocket(), Reason :: reason()`.
  """.
  -spec transport_accept(ListenSocket, Timeout) -> {ok, SslSocket} | {error, Reason}.

  -doc """
  Create new session keys.
  Types: `SslSocket :: sslsocket(), Type :: write | read_write`.
  """.
  -spec update_keys(SslSocket, Type) -> ok | {error, reason()}.

  -doc """
  Lists information, mainly concerning TLS/DTLS versions, in runtime for debugging and testing purposes.
  Types: `VersionInfo :: {ssl_app, string()} | {supported | available | implemented, [tls_version()]} | {supported_dtls | available_dtls | implemented_dtls, [dtls_version()]}`.
  """.
  -spec versions() -> [VersionInfo].
