-doc """
Erlang/OTP common_test module. Call its exports as `unix_telnet:Function(Args)`.
""".
-module(unix_telnet).

  -doc """
  Callback for ct_telnet.erl.
  Types: `ConnName :: ct:target_name(), Ip :: inet:socket_address() | inet:hostname(), Port :: inet:port_number(), Timeout :: timeout(), KeepAlive :: boolean(), TCPNoDelay :: boolean(), Extra :: {Username, Password} | KeyOrName, Username :: iodata(), Password :: iodata(), KeyOrName :: ct:key_or_name(), Handle :: ct_telnet:handle(), Reason :: term()`.
  """.
  -spec connect(ConnName, Ip, Port, Timeout, KeepAlive, TCPNoDelay, Extra) -> {ok, Handle} | {error, Reason}.

  -doc """
  Callback for ct_telnet.erl.
  Types: `Pattern :: ct_telnet:prompt_regexp()`.
  """.
  -spec get_prompt_regexp() -> Pattern.
