-doc """
Erlang/OTP inets module. Call its exports as `httpc:Function(Args)`.
""".
-module(httpc).

  -doc """
  Equivalent to cancel_request/2.
  Types: `RequestId :: any()`.
  """.
  -spec cancel_request(RequestId) -> ok.

  -doc """
  Cancels an asynchronous HTTP request. Notice that this does not guarantee that the request response is not delivered. Because it is asynchronous, the request can already have been completed when the cancellation arrives.
  Types: `RequestId :: any(), Profile :: atom() | pid()`.
  """.
  -spec cancel_request(RequestId, Profile) -> ok.

  -doc """
  Equivalent to cookie_header/2.
  Types: `Url :: uri_string:uri_string(), HttpHeader :: {Field :: [byte()], Value :: binary() | iolist()}, Reason :: term()`.
  """.
  -spec cookie_header(Url) -> HttpHeader | {error, Reason}.

  -doc """
  Returns the cookie header that would have been sent when making a request to Url using profile Profile. If no profile is specified, the default profile is used.
  Types: `Url :: uri_string:uri_string(), HttpHeader :: {Field :: [byte()], Value :: binary() | iolist()}, ProfileOrOpts :: Profile | Opts, Profile :: atom() | pid(), Opts :: [CookieHeaderOpt], CookieHeaderOpt :: {ipv6_host_with_brackets, boolean()}, Reason :: term()`.
  """.
  -spec cookie_header(Url, ProfileOrOpts) -> HttpHeader | {error, Reason}.

  -doc """
  Returns the cookie header that would have been sent when making a request to Url using profile Profile. If no profile is specified, the default profile is used.
  Types: `Url :: uri_string:uri_string(), HttpHeader :: {Field :: [byte()], Value :: binary() | iolist()}, Profile :: atom() | pid(), Opts :: [CookieHeaderOpt], CookieHeaderOpt :: {ipv6_host_with_brackets, boolean()}, Reason :: term()`.
  """.
  -spec cookie_header(Url, Opts, Profile) -> HttpHeader | {error, Reason}.

  -doc """
  Equivalent to get_options/2.
  Types: `OptionItems :: all | [OptionItem], OptionItem :: proxy | https_proxy | max_sessions | max_connections_open | keep_alive_timeout | max_keep_alive_length | pipeline_timeout | max_pipeline_length | cookies | ipfamily | ip | port | socket_opts | verbose | unix_socket, Values :: [{OptionItem, term()}], Reason :: term()`.
  """.
  -spec get_options(OptionItems) -> {ok, Values} | {error, Reason}.

  -doc """
  Retrieves the options currently used by the client.
  Types: `OptionItems :: all | [OptionItem], OptionItem :: proxy | https_proxy | max_sessions | max_connections_open | keep_alive_timeout | max_keep_alive_length | pipeline_timeout | max_pipeline_length | cookies | ipfamily | ip | port | socket_opts | verbose | unix_socket, Values :: [{OptionItem, term()}], Profile :: atom() | pid(), Reason :: term()`.
  """.
  -spec get_options(OptionItems, Profile) -> {ok, Values} | {error, Reason}.

  -doc """
  Equivalent to info/1.
  Types: `Reason :: term()`.
  """.
  -spec info() -> list() | {error, Reason}.

  -doc """
  Produces a list of miscellaneous information. Intended for debugging. If no profile is specified, the default profile is used.
  Types: `Reason :: term(), Profile :: atom() | pid()`.
  """.
  -spec info(Profile) -> list() | {error, Reason}.

  -doc """
  Equivalent to request/2.
  Types: `Result :: {StatusLine :: {HttpVersion, StatusCode, string()}, [HttpHeader], HttpBodyResult} | {StatusCode, HttpBodyResult} | RequestId | saved_to_file, HttpBodyResult :: string() | binary(), HttpVersion :: string(), StatusCode :: non_neg_integer(), HttpHeader :: {Field :: [byte()], Value :: binary() | iolist()}, RequestId :: any()`.
  """.
  -spec request(uri_string:uri_string()) -> {ok, Result} | {error, term()}.

  -doc """
  Equivalent to httpc:request(get, {Url, []}, [], []).
  Types: `Url :: uri_string:uri_string(), Profile :: atom() | pid(), Result :: {StatusLine, [HttpHeader], HttpBodyResult} | {StatusCode, HttpBodyResult} | RequestId | saved_to_file, HttpHeader :: {Field :: [byte()], Value :: binary() | iolist()}, HttpBodyResult :: string() | binary(), StatusLine :: {HttpVersion, StatusCode, string()}, HttpVersion :: string(), StatusCode :: non_neg_integer(), RequestId :: any()`.
  """.
  -spec request(Url, Profile) -> {ok, Result} | {error, term()}.

  -doc """
  Equivalent to request/5.
  Types: `Method :: head | get | put | patch | post | trace | options | delete, Request :: {uri_string:uri_string(), [HttpHeader]} | {uri_string:uri_string(), [HttpHeader], ContentType :: string(), HttpBody}, HttpBody :: iolist() | binary() | {fun((Accumulator :: term()) -> eof | {ok, iolist(), Accumulator :: term()}), Accumulator :: term()} | {chunkify, fun((Accumulator :: term()) -> eof | {ok, iolist(), Accumulator :: term()}), Accumulator :: term()}, HttpOptions :: [HttpOption], HttpOption :: {timeout, timeout()} | {connect_timeout, timeout()} | {ssl, [ssl:tls_option()]} | {autoredirect, boolean()} | {autoretry, timeout()} | {proxy_auth, {string(), string()}} | {version, HttpVersion} | {relaxed, boolean()}, Options :: [OptionRequest], OptionRequest :: {sync, boolean()} | {stream, StreamTo} | {body_format, BodyFormat} | {full_result, boolean()} | {headers_as_is, boolean()} | {socket_opts, [SocketOpt]} | {receiver, Receiver} | {ipv6_host_with_brackets, boolean()} | {max_header_size, MaxSize} | {max_body_size, MaxSize}, StreamTo :: none | self | {self, once} | file:name_all(), SocketOpt :: term(), BodyFormat :: string | binary, Receiver :: pid() | fun((term()) -> term()) | {ReceiverModule :: atom(), ReceiverFunction :: atom(), ReceiverArgs :: list()}, MaxSize :: non_neg_integer() | nolimit, Result :: {StatusLine, [HttpHeader], HttpBodyResult} | {StatusCode, HttpBodyResult} | RequestId | saved_to_file, StatusCode :: non_neg_integer(), StatusLine :: {HttpVersion, StatusCode, string()}, HttpVersion :: string(), HttpHeader :: {Field :: [byte()], Value :: binary() | iolist()}, HttpBodyResult :: string() | binary(), RequestId :: any()`.
  """.
  -spec request(Method, Request, HttpOptions, Options) -> {ok, Result} | {error, term()}.

  -doc """
  Sends an HTTP request. The function can be both synchronous and asynchronous. In the latter case, the function returns {ok, RequestId} and then the information is delivered to the receiver depending on that value.
  Types: `Method :: head | get | put | patch | post | trace | options | delete, Request :: {uri_string:uri_string(), [HttpHeader]} | {uri_string:uri_string(), [HttpHeader], ContentType :: string(), HttpBody}, HttpBody :: iolist() | binary() | {fun((Accumulator :: term()) -> eof | {ok, iolist(), Accumulator :: term()}), Accumulator :: term()} | {chunkify, fun((Accumulator :: term()) -> eof | {ok, iolist(), Accumulator :: term()}), Accumulator :: term()}, HttpHeader :: {Field :: [byte()], Value :: binary() | iolist()}, HttpOptions :: [HttpOption], HttpOption :: {timeout, timeout()} | {connect_timeout, timeout()} | {ssl, [ssl:tls_option()]} | {autoredirect, boolean()} | {autoretry, timeout()} | {proxy_auth, {string(), string()}} | {version, HttpVersion} | {relaxed, boolean()}, Options :: [OptionRequest], OptionRequest :: {sync, boolean()} | {stream, StreamTo} | {body_format, BodyFormat} | {full_result, boolean()} | {headers_as_is, boolean()} | {socket_opts, [SocketOpt]} | {receiver, Receiver} | {ipv6_host_with_brackets, boolean()} | {max_header_size, MaxSize} | {max_body_size, MaxSize}, StreamTo :: none | self | {self, once} | file:name_all(), BodyFormat :: string | binary, SocketOpt :: term(), Receiver :: pid() | fun((term()) -> term()) | {ReceiverModule :: atom(), ReceiverFunction :: atom(), ReceiverArgs :: list()}, MaxSize :: non_neg_integer() | nolimit, Profile :: atom() | pid(), HttpVersion :: string(), Result :: {StatusLine, [HttpHeader], HttpBodyResult} | {StatusCode, HttpBodyResult} | RequestId | saved_to_file, StatusLine :: {HttpVersion, StatusCode, string()}, StatusCode :: non_neg_integer(), HttpBodyResult :: string() | binary(), RequestId :: any()`.
  """.
  -spec request(Method, Request, HttpOptions, Options, Profile) -> {ok, Result} | {error, term()}.

  -doc """
  Equivalent to reset_cookies/1.
  Types: `Void :: term()`.
  """.
  -spec reset_cookies() -> Void.

  -doc """
  Resets (clears) the cookie database for the specified Profile. If no profile is specified the default profile is used.
  Types: `Profile :: atom() | pid(), Void :: term()`.
  """.
  -spec reset_cookies(Profile) -> Void.

  -doc """
  Equivalent to set_options/2.
  Types: `Options :: [Option], Option :: {proxy, {Proxy, NoProxy}} | {https_proxy, {Proxy, NoProxy}} | {max_connections_open, MaxConnectionsOpen} | {max_sessions, MaxSessions} | {max_keep_alive_length, MaxKeepAlive} | {keep_alive_timeout, KeepAliveTimeout} | {max_pipeline_length, MaxPipeline} | {pipeline_timeout, PipelineTimeout} | {cookies, CookieMode} | {ipfamily, IpFamily} | {ip, IpAddress} | {port, Port} | {socket_opts, SocketOpts} | {verbose, VerboseMode} | {unix_socket, UnixSocket}, Proxy :: {HostName, Port}, Port :: non_neg_integer(), NoProxy :: [DomainDesc | HostName | IpAddressDesc], MaxSessions :: integer(), MaxConnectionsOpen :: integer(), MaxKeepAlive :: integer(), KeepAliveTimeout :: integer(), MaxPipeline :: integer(), PipelineTimeout :: integer(), CookieMode :: enabled | disabled | verify, IpFamily :: inet | inet6 | local | inet6fb4, IpAddressDesc :: string(), IpAddress :: inet:ip_address(), VerboseMode :: false | verbose | debug | trace, SocketOpts :: [SocketOpt], SocketOpt :: term(), UnixSocket :: file:name_all(), Reason :: term(), DomainDesc :: string(), HostName :: string()`.
  """.
  -spec set_options(Options) -> ok | {error, Reason}.

  -doc """
  Sets options to be used for subsequent requests.
  Types: `Options :: [Option], Option :: {proxy, {Proxy, NoProxy}} | {https_proxy, {Proxy, NoProxy}} | {max_connections_open, MaxConnectionsOpen} | {max_sessions, MaxSessions} | {max_keep_alive_length, MaxKeepAlive} | {keep_alive_timeout, KeepAliveTimeout} | {max_pipeline_length, MaxPipeline} | {pipeline_timeout, PipelineTimeout} | {cookies, CookieMode} | {ipfamily, IpFamily} | {ip, IpAddress} | {port, Port} | {socket_opts, [SocketOpt]} | {verbose, VerboseMode} | {unix_socket, UnixSocket}, Profile :: atom() | pid(), SocketOpt :: term(), Proxy :: {HostName, Port}, Port :: non_neg_integer(), NoProxy :: [DomainDesc | HostName | IpAddressDesc], MaxConnectionsOpen :: integer() | infinity, MaxSessions :: integer(), MaxKeepAlive :: integer(), KeepAliveTimeout :: integer(), MaxPipeline :: integer(), PipelineTimeout :: integer(), CookieMode :: enabled | disabled | verify, IpFamily :: inet | inet6 | local | inet6fb4, IpAddressDesc :: string(), IpAddress :: inet:ip_address(), VerboseMode :: false | verbose | debug | trace, UnixSocket :: string(), Reason :: term(), DomainDesc :: string(), HostName :: string()`.
  """.
  -spec set_options(Options, Profile) -> ok | {error, Reason}.

  -doc """
  Returns ssl options which can be used to verify the host, uses public_key:cacerts_get() to read CA certicates and if WildcardHostName is true adds the hostname check from public_key:public_key:pkix_verify_hostname_match_fun(https) to the options.
  Types: `WildcardHostName :: boolean()`.
  """.
  -spec ssl_verify_host_options(WildcardHostName) -> list().

  -doc """
  Equivalent to store_cookies/3.
  Types: `SetCookieHeaders :: [HttpHeader], HttpHeader :: {Field :: [byte()], Value :: binary() | iolist()}, Url :: term(), Reason :: term()`.
  """.
  -spec store_cookies(SetCookieHeaders, Url) -> ok | {error, Reason}.

  -doc """
  Saves the cookies defined in SetCookieHeaders in the client profile cookie database. Call this function if option cookies is set to verify. If no profile is specified, the default profile is used.
  Types: `SetCookieHeaders :: [HttpHeader], HttpHeader :: {Field :: [byte()], Value :: binary() | iolist()}, Url :: term(), Profile :: atom() | pid(), Reason :: term()`.
  """.
  -spec store_cookies(SetCookieHeaders, Url, Profile) -> ok | {error, Reason}.

  -doc """
  Triggers the next message to be streamed, that is, the same behavior as active ones for sockets.
  Types: `Pid :: pid()`.
  """.
  -spec stream_next(Pid) -> ok.

  -doc """
  Equivalent to which_cookies/1.
  Types: `CookieStores :: {cookies, Cookies} | {session_cookies, Cookies}, Cookies :: [term()]`.
  """.
  -spec which_cookies() -> [CookieStores].

  -doc """
  Produces a list of the entire cookie database. Intended for debugging/testing purposes. If no profile is specified, the default profile is used.
  Types: `Profile :: atom() | pid(), CookieStores :: {cookies, Cookies} | {session_cookies, Cookies}, Cookies :: [term()]`.
  """.
  -spec which_cookies(Profile) -> [CookieStores].

  -doc """
  Equivalent to which_sessions/1.
  Types: `SessionInfo :: {GoodSession, BadSessions, NonSessions}, GoodSession :: [Session], BadSessions :: [term()], NonSessions :: [term()], Session :: term()`.
  """.
  -spec which_sessions() -> SessionInfo.

  -doc """
  This function is intended for debugging only. It produces a slightly processed dump of the session database. The first list of the session information tuple will contain session information on an internal format. The last two lists of the session information tuple should always be empty if the code is working as intended. If no profile is specified, the default profile is used.
  Types: `Profile :: atom() | pid(), SessionInfo :: {GoodSession, BadSessions, NonSessions}, GoodSession :: [Session], BadSessions :: [term()], NonSessions :: [term()], Session :: term()`.
  """.
  -spec which_sessions(Profile) -> SessionInfo.
