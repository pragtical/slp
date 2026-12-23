-doc """
Erlang/OTP ssh module. Call its exports as `ssh_connection:Function(Args)`.
""".
-module(ssh_connection).

  -doc """
  Adjusts the SSH flow control window. This is to be done by both the client- and server-side channel processes.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), NumOfBytes :: integer()`.
  """.
  -spec adjust_window(ConnectionRef, ChannelId, NumOfBytes) -> ok.

  -doc """
  A server- or client-channel process can choose to close their session by sending a close event.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id()`.
  """.
  -spec close(ConnectionRef, ChannelId) -> ok.

  -doc """
  Is to be called by a client-channel process to request that the server starts executing the given command. The result is several messages according to the following pattern. The last message is a channel close message, as the exec request is a one-time execution that closes the channel when it is done.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), Command :: string(), Timeout :: timeout()`.
  """.
  -spec exec(ConnectionRef, ChannelId, Command, Timeout) -> result().

  -doc """
  Is to be called by a server-channel process to send the exit status of a command to the client.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), Status :: integer()`.
  """.
  -spec exit_status(ConnectionRef, ChannelId, Status) -> ok.

  -doc """
  Equivalent to ptty_alloc/4.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), Options :: proplists:proplist()`.
  """.
  -spec ptty_alloc(ConnectionRef, ChannelId, Options) -> result().

  -doc """
  Sends an SSH Connection Protocol pty_req, to allocate a pseudo-terminal. Is to be called by an SSH client process.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), Options :: proplists:proplist(), Timeout :: timeout()`.
  """.
  -spec ptty_alloc(ConnectionRef, ChannelId, Options, Timeout) -> result().

  -doc """
  Sends status replies to requests where the requester has stated that it wants a status report, that is, WantReply = true. If WantReply is false, calling this function becomes a "noop". Is to be called while handling an SSH Connection Protocol message containing a WantReply boolean value.
  Types: `ConnectionRef :: ssh:connection_ref(), WantReply :: boolean(), Status :: req_status(), ChannelId :: ssh:channel_id()`.
  """.
  -spec reply_request(ConnectionRef, WantReply, Status, ChannelId) -> ok.

  -doc """
  Equivalent to send/5.
  """.
  -spec send(connection_ref(), channel_id(), iodata()) -> ok | {error, reason()}.

  -doc """
  Depending on input arguments equivalent to one of send/5 calls specified below.
  """.
  -spec send(connection_ref(), channel_id(), iodata(), timeout()) -> ok | {error, reason()}; (connection_ref(), channel_id(), ssh_data_type_code(), iodata()) -> ok | {error, reason()}.

  -doc """
  Is to be called by client- and server-channel processes to send data to each other.
  """.
  -spec send(connection_ref(), channel_id(), ssh_data_type_code(), iodata(), timeout()) -> ok | {error, reason()}.

  -doc """
  Sends EOF on channel ChannelId.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id()`.
  """.
  -spec send_eof(ConnectionRef, ChannelId) -> ok | {error, closed}.

  -doc """
  Equivalent to session_channel/4.
  Types: `ConnectionRef :: ssh:connection_ref(), Timeout :: timeout(), Result :: {ok, ssh:channel_id()} | {error, reason()}`.
  """.
  -spec session_channel(ConnectionRef, Timeout) -> Result.

  -doc """
  Opens a channel for an SSH session. The channel id returned from this function is the id used as input to the other functions in this module.
  Types: `ConnectionRef :: ssh:connection_ref(), InitialWindowSize :: pos_integer() | undefined, MaxPacketSize :: pos_integer() | undefined, Timeout :: timeout(), Result :: {ok, ssh:channel_id()} | {error, reason()}`.
  """.
  -spec session_channel(ConnectionRef, InitialWindowSize, MaxPacketSize, Timeout) -> Result.

  -doc """
  Environment variables can be passed before starting the shell/command. Is to be called by a client channel processes.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), Var :: string(), Value :: string(), Timeout :: timeout()`.
  """.
  -spec setenv(ConnectionRef, ChannelId, Var, Value, Timeout) -> success.

  -doc """
  Is to be called by a client channel process to request that the user default shell (typically defined in /etc/passwd in Unix systems) is executed at the server end.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), Result :: ok | success | failure | {error, timeout}`.
  """.
  -spec shell(ConnectionRef, ChannelId) -> Result.

  -doc """
  Is to be called by a client-channel process for requesting to execute a predefined subsystem on the server.
  Types: `ConnectionRef :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), Subsystem :: string(), Timeout :: timeout()`.
  """.
  -spec subsystem(ConnectionRef, ChannelId, Subsystem, Timeout) -> result().
