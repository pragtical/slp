-doc """
Erlang/OTP common_test module. Call its exports as `ct_netconfc:Function(Args)`.
""".
-module(ct_netconfc).

  -doc """
  Equivalent to action/3.
  Types: `Client :: client(), Action :: simple_xml(), Result :: ok | {ok, [simple_xml()]} | {error, error_reason()}`.
  """.
  -spec action(Client, Action) -> Result.

  -doc """
  Executes an action. If the return type is void, ok is returned instead of {ok,[simple_xml()]}.
  Types: `Client :: client(), Action :: simple_xml(), Timeout :: timeout(), Result :: ok | {ok, [simple_xml()]} | {error, error_reason()}`.
  """.
  -spec action(Client, Action, Timeout) -> Result.

  -doc """
  Equivalent to close_session/2.
  Types: `Client :: client(), Result :: ok | {error, error_reason()}`.
  """.
  -spec close_session(Client) -> Result.

  -doc """
  Requests graceful termination of the session associated with the client.
  Types: `Client :: client(), Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec close_session(Client, Timeout) -> Result.

  -doc """
  Opens an SSH connection to a NETCONF server.
  Types: `Options :: [option()], Result :: {ok, handle()} | {error, error_reason()}`.
  """.
  -spec connect(Options) -> Result.

  -doc """
  Open an SSH connection to a named NETCONF server.
  Types: `KeyOrName :: ct:key_or_name(), ExtraOptions :: [option()], Result :: {ok, handle()} | {error, error_reason()}`.
  """.
  -spec connect(KeyOrName, ExtraOptions) -> Result.

  -doc """
  Equivalent to copy_config/4.
  Types: `Client :: client(), Target :: netconf_db(), Source :: netconf_db(), Result :: ok | {error, error_reason()}`.
  """.
  -spec copy_config(Client, Target, Source) -> Result.

  -doc """
  Copies configuration data.
  Types: `Client :: client(), Target :: netconf_db(), Source :: netconf_db(), Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec copy_config(Client, Target, Source, Timeout) -> Result.

  -doc """
  Equivalent to create_subscription/3.
  Types: `Client :: client(), Values :: #{stream => Stream, filter => Filter, start => StartTime, stop => StopTime}, Stream :: stream_name(), Filter :: simple_xml() | [simple_xml()], StartTime :: xs_datetime(), StopTime :: xs_datetime(), Result :: ok | {error, error_reason()}; (Client, list() | timeout()) -> Result when Client :: client(), Result :: ok | {error, error_reason()}`.
  """.
  -spec create_subscription(Client, Values) -> Result.

  -doc """
  Creates a subscription for event notifications by sending an RFC 5277 create-subscription RPC to the server. The calling process receives events as messages of type notification/0.
  Types: `Client :: client(), Values :: #{stream => Stream, filter => Filter, start => StartTime, stop => StopTime}, Stream :: stream_name(), Filter :: simple_xml() | [simple_xml()], StartTime :: xs_datetime(), StopTime :: xs_datetime(), Timeout :: timeout(), Result :: ok | {error, error_reason()}; (Client, list(), list() | timeout()) -> Result when Client :: client(), Result :: ok | {error, error_reason()}`.
  """.
  -spec create_subscription(Client, Values, Timeout) -> Result.

  -doc """
  Equivalent to delete_config/3.
  Types: `Client :: client(), Target :: startup | candidate, Result :: ok | {error, error_reason()}`.
  """.
  -spec delete_config(Client, Target) -> Result.

  -doc """
  Deletes configuration data.
  Types: `Client :: client(), Target :: startup | candidate, Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec delete_config(Client, Target, Timeout) -> Result.

  -doc """
  Closes the given SSH connection.
  Types: `Conn :: handle()`.
  """.
  -spec disconnect(Conn) -> ok | {error, error_reason()}.

  -doc """
  Equivalent to edit_config/5.
  Types: `Client :: client(), Target :: netconf_db(), Config :: simple_xml() | [simple_xml()], Result :: ok | {error, error_reason()}`.
  """.
  -spec edit_config(Client, Target, Config) -> Result.

  -doc """
  Equivalent to edit_config/5.
  Types: `Client :: client(), Target :: netconf_db(), Config :: simple_xml() | [simple_xml()], OptParams :: [simple_xml()], Result :: ok | {error, error_reason()}; (Client, Target, Config, Timeout) -> Result when Client :: client(), Target :: netconf_db(), Config :: simple_xml(), Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec edit_config(Client, Target, Config, OptParams) -> Result.

  -doc """
  Edits configuration data.
  Types: `Client :: client(), Target :: netconf_db(), Config :: simple_xml() | [simple_xml()], OptParams :: [simple_xml()], Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec edit_config(Client, Target, Config, OptParams, Timeout) -> Result.

  -doc """
  Equivalent to get/3.
  Types: `Client :: client(), Filter :: simple_xml() | xpath(), Result :: {ok, [simple_xml()]} | {error, error_reason()}`.
  """.
  -spec get(Client, Filter) -> Result.

  -doc """
  Gets data.
  Types: `Client :: client(), Filter :: simple_xml() | xpath(), Timeout :: timeout(), Result :: {ok, [simple_xml()]} | {error, error_reason()}`.
  """.
  -spec get(Client, Filter, Timeout) -> Result.

  -doc """
  Equivalent to get_capabilities/2.
  Types: `Client :: client(), Result :: [string()] | {error, error_reason()}`.
  """.
  -spec get_capabilities(Client) -> Result.

  -doc """
  Returns the server capabilities as received in its hello message.
  Types: `Client :: client(), Timeout :: timeout(), Result :: [string()] | {error, error_reason()}`.
  """.
  -spec get_capabilities(Client, Timeout) -> Result.

  -doc """
  Equivalent to get_config/4.
  Types: `Client :: client(), Source :: netconf_db(), Filter :: simple_xml() | xpath(), Result :: {ok, [simple_xml()]} | {error, error_reason()}`.
  """.
  -spec get_config(Client, Source, Filter) -> Result.

  -doc """
  Gets configuration data.
  Types: `Client :: client(), Source :: netconf_db(), Filter :: simple_xml() | xpath(), Timeout :: timeout(), Result :: {ok, [simple_xml()]} | {error, error_reason()}`.
  """.
  -spec get_config(Client, Source, Filter, Timeout) -> Result.

  -doc """
  Equivalent to get_event_streams/3.
  Types: `Client :: client(), Result :: {ok, streams()} | {error, error_reason()}`.
  """.
  -spec get_event_streams(Client) -> Result.

  -doc """
  Equivalent to get_event_streams/3.
  Types: `Client :: client(), Timeout :: timeout(), Result :: {ok, streams()} | {error, error_reason()}; (Client, Streams) -> Result when Client :: client(), Streams :: [stream_name()], Result :: {ok, streams()} | {error, error_reason()}`.
  """.
  -spec get_event_streams(Client, Timeout) -> Result.

  -doc """
  Sends a request to get the specified event streams.
  Types: `Client :: client(), Streams :: [stream_name()], Timeout :: timeout(), Result :: {ok, streams()} | {error, error_reason()}`.
  """.
  -spec get_event_streams(Client, Streams, Timeout) -> Result.

  -doc """
  Equivalent to get_session_id/2.
  Types: `Client :: client(), Result :: pos_integer() | {error, error_reason()}`.
  """.
  -spec get_session_id(Client) -> Result.

  -doc """
  Returns the session Id associated with the specified client.
  Types: `Client :: client(), Timeout :: timeout(), Result :: pos_integer() | {error, error_reason()}`.
  """.
  -spec get_session_id(Client, Timeout) -> Result.

  -doc """
  Equivalent to hello/3.
  Types: `Client :: handle(), Result :: ok | {error, error_reason()}`.
  """.
  -spec hello(Client) -> Result.

  -doc """
  Equivalent to hello/3.
  Types: `Client :: handle(), Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec hello(Client, Timeout) -> Result.

  -doc """
  Exchanges hello messages with the server. Returns when the server hello has been received or after the specified timeout.
  Types: `Client :: handle(), Options :: [{capability, [string()]}], Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec hello(Client, Options, Timeout) -> Result.

  -doc """
  Equivalent to kill_session/3.
  Types: `Client :: client(), SessionId :: pos_integer(), Result :: ok | {error, error_reason()}`.
  """.
  -spec kill_session(Client, SessionId) -> Result.

  -doc """
  Forces termination of the session associated with the supplied session Id.
  Types: `Client :: client(), SessionId :: pos_integer(), Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec kill_session(Client, SessionId, Timeout) -> Result.

  -doc """
  Equivalent to lock/3.
  Types: `Client :: client(), Target :: netconf_db(), Result :: ok | {error, error_reason()}`.
  """.
  -spec lock(Client, Target) -> Result.

  -doc """
  Locks the configuration target.
  Types: `Client :: client(), Target :: netconf_db(), Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec lock(Client, Target, Timeout) -> Result.

  -doc """
  Opens a NETCONF session, but does not send hello.
  Types: `Options :: [option()], Result :: {ok, handle()} | {error, error_reason()}`.
  """.
  -spec only_open(Options) -> Result.

  -doc """
  Opens a named NETCONF session, but does not send hello.
  Types: `KeyOrName :: ct:key_or_name(), ExtraOptions :: [option()], Result :: {ok, handle()} | {error, error_reason()}`.
  """.
  -spec only_open(KeyOrName, ExtraOptions) -> Result.

  -doc """
  Opens a NETCONF session and exchanges hello messages.
  Types: `Options :: [option()], Result :: {ok, handle()} | {error, error_reason()}`.
  """.
  -spec open(Options) -> Result.

  -doc """
  Opens a named NETCONF session and exchanges hello messages.
  Types: `KeyOrName :: ct:key_or_name(), ExtraOption :: [option()], Result :: {ok, handle()} | {error, error_reason()}`.
  """.
  -spec open(KeyOrName, ExtraOption) -> Result.

  -doc """
  Equivalent to send/3.
  Types: `Client :: client(), SimpleXml :: simple_xml(), Result :: simple_xml() | {error, error_reason()}`.
  """.
  -spec send(Client, SimpleXml) -> Result.

  -doc """
  Sends an XML document to the server.
  Types: `Client :: client(), SimpleXml :: simple_xml(), Timeout :: timeout(), Result :: simple_xml() | {error, error_reason()}`.
  """.
  -spec send(Client, SimpleXml, Timeout) -> Result.

  -doc """
  Equivalent to send_rpc/3.
  Types: `Client :: client(), SimpleXml :: simple_xml(), Result :: [simple_xml()] | {error, error_reason()}`.
  """.
  -spec send_rpc(Client, SimpleXml) -> Result.

  -doc """
  Sends a NETCONF rpc request to the server.
  Types: `Client :: client(), SimpleXml :: simple_xml(), Timeout :: timeout(), Result :: [simple_xml()] | {error, error_reason()}`.
  """.
  -spec send_rpc(Client, SimpleXml, Timeout) -> Result.

  -doc """
  Equivalent to session/3.
  Types: `Conn :: handle(), Result :: {ok, handle()} | {error, error_reason()}`.
  """.
  -spec session(Conn) -> Result.

  -doc """
  Equivalent to session/3.
  Types: `Conn :: handle(), Options :: [session_option()], Result :: {ok, handle()} | {error, error_reason()}; (KeyOrName, Conn) -> Result when KeyOrName :: ct:key_or_name(), Conn :: handle(), Result :: {ok, handle()} | {error, error_reason()}`.
  """.
  -spec session(Conn, Options) -> Result.

  -doc """
  Opens a NETCONF session as a channel on the given SSH connection, and exchanges hello messages with the server.
  Types: `Conn :: handle(), Options :: [session_option()], KeyOrName :: ct:key_or_name(), Result :: {ok, handle()} | {error, error_reason()}`.
  """.
  -spec session(KeyOrName, Conn, Options) -> Result.

  -doc """
  Equivalent to unlock/3.
  Types: `Client :: client(), Target :: netconf_db(), Result :: ok | {error, error_reason()}`.
  """.
  -spec unlock(Client, Target) -> Result.

  -doc """
  Unlocks the configuration target.
  Types: `Client :: client(), Target :: netconf_db(), Timeout :: timeout(), Result :: ok | {error, error_reason()}`.
  """.
  -spec unlock(Client, Target, Timeout) -> Result.
