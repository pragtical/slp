-doc """
Erlang/OTP ssh module. Call its exports as `ssh_client_channel:Function(Args)`.
""".
-module(ssh_client_channel).

  -doc """
  Equivalent to call/3.
  Types: `ChannelRef :: pid(), Msg :: term(), Reply :: term(), Reason :: closed | timeout`.
  """.
  -spec call(ChannelRef, Msg) -> Reply | {error, Reason}.

  -doc """
  Makes a synchronous call to the channel process by sending a message and waiting until a reply arrives, or a time-out occurs. The channel calls Module:handle_call/3 to handle the message. If the channel process does not exist, {error, closed} is returned.
  Types: `ChannelRef :: pid(), Msg :: term(), Timeout :: timeout(), Reply :: term(), Reason :: closed | timeout`.
  """.
  -spec call(ChannelRef, Msg, Timeout) -> Reply | {error, Reason}.

  -doc """
  Sends an asynchronous message to the channel process and returns ok immediately, ignoring if the destination node or channel process does not exist. The channel calls Module:handle_cast/2 to handle the message.
  Types: `ChannelRef :: pid(), Msg :: term()`.
  """.
  -spec cast(ChannelRef, Msg) -> ok.

  -doc """
  Makes an existing process an ssh_client_channel (replaces ssh_channel) process.
  Types: `State :: term()`.
  """.
  -spec enter_loop(State) -> no_return().

  -doc """
  Initiates a client channel.
  Types: `Args :: [[{Option :: term(), Value :: term()}]], State :: term(), Timeout :: timeout(), Reason :: term()`.
  """.
  -spec init(Args) -> {ok, State} | {ok, State, Timeout} | {stop, Reason}.

  -doc """
  This function can be used by a channel to send a reply to a client that called call/[2,3] when the reply cannot be defined in the return value of Module:handle_call/3.
  Types: `Client :: client(), Reply :: term()`.
  """.
  -spec reply(Client, Reply) -> _.

  -doc """
  Equivalent to start_link/4.
  Types: `SshConnection :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), ChannelCb :: atom(), CbInitArgs :: term(), ChannelRef :: pid()`.
  """.
  -spec start(SshConnection, ChannelId, ChannelCb, CbInitArgs) -> {ok, ChannelRef} | {error, Reason :: term()}.

  -doc """
  Starts a process that handles an SSH channel. It is called internally, by the ssh daemon, or explicitly by the ssh client implementations. The behavior sets the trap_exit flag to true.
  Types: `SshConnection :: ssh:connection_ref(), ChannelId :: ssh:channel_id(), ChannelCb :: atom(), CbInitArgs :: term(), ChannelRef :: pid()`.
  """.
  -spec start_link(SshConnection, ChannelId, ChannelCb, CbInitArgs) -> {ok, ChannelRef} | {error, Reason :: term()}.
