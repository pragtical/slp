-doc """
Erlang/OTP common_test module. Call its exports as `ct_ssh:Function(Args)`.
""".
-module(ct_ssh).

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Position :: integer(), Length :: integer(), Result :: {async, N} | {error, Reason}, N :: term(), Reason :: term()`.
  """.
  -spec apread(SSH, Handle, Position, Length) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Position :: integer(), Length :: integer(), Result :: {async, N} | {error, Reason}, N :: term(), Reason :: term()`.
  """.
  -spec apread(SSH, Server, Handle, Position, Length) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Position :: integer(), Data :: binary(), Result :: {async, N} | {error, Reason}, N :: term(), Reason :: term()`.
  """.
  -spec apwrite(SSH, Handle, Position, Data) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Position :: integer(), Data :: binary(), Result :: {async, N} | {error, Reason}, N :: term(), Reason :: term()`.
  """.
  -spec apwrite(SSH, Server, Handle, Position, Data) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Len :: integer(), Result :: {async, N} | {error, Reason}, N :: term(), Reason :: term()`.
  """.
  -spec aread(SSH, Handle, Len) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Len :: integer(), Result :: {async, N} | {error, Reason}, N :: term(), Reason :: term()`.
  """.
  -spec aread(SSH, Server, Handle, Len) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Data :: binary(), Result :: {async, N} | {error, Reason}, N :: term(), Reason :: term()`.
  """.
  -spec awrite(SSH, Handle, Data) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Data :: binary(), Result :: {async, N} | {error, Reason}, N :: term(), Reason :: term()`.
  """.
  -spec awrite(SSH, Server, Handle, Data) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec close(SSH, Handle) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec close(SSH, Server, Handle) -> Result.

  -doc """
  Equivalent to connect(KeyOrName, host, []).
  Types: `KeyOrName :: ct:key_or_name(), Handle :: handle(), Reason :: term()`.
  """.
  -spec connect(KeyOrName) -> {ok, Handle} | {error, Reason}.

  -doc """
  Opens an SSH or SFTP connection using the information associated with KeyOrName (see connect/3).
  Types: `KeyOrName :: ct:key_or_name(), ConnType :: connection_type(), Handle :: handle(), Reason :: term(); (KeyOrName, ExtraOpts) -> {ok, Handle} | {error, Reason} when KeyOrName :: ct:key_or_name(), ExtraOpts :: [ExtraOption], ExtraOption :: {ssh, Address} | {sftp, Address} | ssh:client_option() | ssh_sftp:sftp_option(), Address :: ssh:host(), Handle :: handle(), Reason :: term()`.
  """.
  -spec connect(KeyOrName, ConnType) -> {ok, Handle} | {error, Reason}.

  -doc """
  Opens an SSH or SFTP connection using the information associated with KeyOrName.
  Types: `KeyOrName :: ct:key_or_name(), ConnType :: connection_type(), ExtraOpts :: [ExtraOption], ExtraOption :: {ssh, Address} | {sftp, Address} | ssh:client_option() | ssh_sftp:sftp_option(), Address :: ssh:host(), Handle :: handle(), Reason :: term()`.
  """.
  -spec connect(KeyOrName, ConnType, ExtraOpts) -> {ok, Handle} | {error, Reason}.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Name :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec del_dir(SSH, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Name :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec del_dir(SSH, Server, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Name :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec delete(SSH, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Name :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec delete(SSH, Server, Name) -> Result.

  -doc """
  Closes an SSH/SFTP connection.
  Types: `SSH :: connection(), Reason :: term()`.
  """.
  -spec disconnect(SSH) -> ok | {error, Reason}.

  -doc """
  Equivalent to exec(SSH, Command, DefaultTimeout).
  Types: `SSH :: connection(), Command :: string(), Data :: string(), Reason :: term()`.
  """.
  -spec exec(SSH, Command) -> {ok, Data} | {timeout, Data} | {error, Reason}.

  -doc """
  Requests server to perform Command, (see exec/4).
  Types: `SSH :: connection(), Command :: string(), Timeout :: timeout(), Data :: string(), Reason :: term(); (SSH, ChannelId, Command) -> {ok, Data} | {timeout, Data} | {error, Reason} when SSH :: connection(), ChannelId :: ssh_channel_id(), Command :: string(), Data :: string(), Reason :: term()`.
  """.
  -spec exec(SSH, Command, Timeout) -> {ok, Data} | {timeout, Data} | {error, Reason}.

  -doc """
  Requests server to perform Command. A previously opened session channel is used for the request. Data is received from the server as a result of the command.
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id() | undefined, Command :: string(), Timeout :: timeout(), Data :: string(), Reason :: term()`.
  """.
  -spec exec(SSH, ChannelId, Command, Timeout) -> {ok, Data} | {timeout, Data} | {error, Reason}.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Result :: {ok, FileInfo} | {error, Reason}, FileInfo :: file:file_info(), Reason :: term()`.
  """.
  -spec get_file_info(SSH, Handle) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Result :: {ok, FileInfo} | {error, Reason}, FileInfo :: file:file_info(), Reason :: term()`.
  """.
  -spec get_file_info(SSH, Server, Handle) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Path :: file:filename(), Result :: {ok, FileNames} | {error, Reason}, FileNames :: [FileName], FileName :: file:filename(), Reason :: term()`.
  """.
  -spec list_dir(SSH, Path) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Path :: file:filename(), Result :: {ok, FileNames} | {error, Reason}, FileNames :: [FileName], FileName :: file:filename(), Reason :: term()`.
  """.
  -spec list_dir(SSH, Server, Path) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Name :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec make_dir(SSH, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Name :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec make_dir(SSH, Server, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Name :: file:filename(), Target :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec make_symlink(SSH, Name, Target) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Name :: file:filename(), Target :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec make_symlink(SSH, Server, Name, Target) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), File :: file:filename(), Mode :: [read | write | append | binary | raw], Result :: {ok, Handle} | {error, Reason}, Handle :: term(), Reason :: term()`.
  """.
  -spec open(SSH, File, Mode) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), File :: file:filename(), Mode :: [read | write | append | binary | raw], Result :: {ok, Handle} | {error, Reason}, Handle :: term(), Reason :: term()`.
  """.
  -spec open(SSH, Server, File, Mode) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Path :: file:filename(), Result :: {ok, Handle} | {error, Reason}, Handle :: term(), Reason :: term()`.
  """.
  -spec opendir(SSH, Path) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Path :: file:filename(), Result :: {ok, Handle} | {error, Reason}, Handle :: term(), Reason :: term()`.
  """.
  -spec opendir(SSH, Server, Path) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Location :: Offset | {bof, Offset} | {cur, Offset} | {eof, Offset} | bof | cur | eof, Offset :: integer(), Result :: {ok, NewPosition} | {error, Reason}, NewPosition :: integer(), Reason :: term()`.
  """.
  -spec position(SSH, Handle, Location) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Location :: Offset | {bof, Offset} | {cur, Offset} | {eof, Offset} | bof | cur | eof, Offset :: integer(), Result :: {ok, NewPosition} | {error, Reason}, NewPosition :: integer(), Reason :: term()`.
  """.
  -spec position(SSH, Server, Handle, Location) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Position :: integer(), Length :: integer(), Result :: {ok, Data} | eof | {error, Reason}, Data :: string() | binary(), Reason :: term()`.
  """.
  -spec pread(SSH, Handle, Position, Length) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Position :: integer(), Length :: integer(), Result :: {ok, Data} | eof | {error, Reason}, Data :: string() | binary(), Reason :: term()`.
  """.
  -spec pread(SSH, Server, Handle, Position, Length) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Position :: integer(), Data :: iolist(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec pwrite(SSH, Handle, Position, Data) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Position :: integer(), Data :: iolist(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec pwrite(SSH, Server, Handle, Position, Data) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Len :: integer(), Result :: {ok, Data} | eof | {error, Reason}, Data :: string() | binary(), Reason :: term()`.
  """.
  -spec read(SSH, Handle, Len) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Len :: integer(), Result :: {ok, Data} | eof | {error, Reason}, Data :: string() | binary(), Reason :: term()`.
  """.
  -spec read(SSH, Server, Handle, Len) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), File :: file:filename(), Result :: {ok, Data} | {error, Reason}, Data :: binary(), Reason :: term()`.
  """.
  -spec read_file(SSH, File) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), File :: file:filename(), Result :: {ok, Data} | {error, Reason}, Data :: binary(), Reason :: term()`.
  """.
  -spec read_file(SSH, Server, File) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Name :: file:filename(), Result :: {ok, FileInfo} | {error, Reason}, FileInfo :: file:file_info(), Reason :: term()`.
  """.
  -spec read_file_info(SSH, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Name :: file:filename(), Result :: {ok, FileInfo} | {error, Reason}, FileInfo :: file:file_info(), Reason :: term()`.
  """.
  -spec read_file_info(SSH, Server, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Name :: file:filename(), Result :: {ok, Target} | {error, Reason}, Target :: file:filename(), Reason :: term()`.
  """.
  -spec read_link(SSH, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Name :: file:filename(), Result :: {ok, Target} | {error, Reason}, Target :: file:filename(), Reason :: term()`.
  """.
  -spec read_link(SSH, Server, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Name :: string(), Result :: {ok, FileInfo} | {error, Reason}, FileInfo :: file:file_info(), Reason :: term()`.
  """.
  -spec read_link_info(SSH, Name) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Name :: file:filename(), Result :: {ok, FileInfo} | {error, Reason}, FileInfo :: file:file_info(), Reason :: term()`.
  """.
  -spec read_link_info(SSH, Server, Name) -> Result.

  -doc """
  Equivalent to receive_response(SSH, ChannelId, close, DefaultTimeout).
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Data :: string(), Reason :: term()`.
  """.
  -spec receive_response(SSH, ChannelId) -> {ok, Data} | {timeout, Data} | {error, Reason}.

  -doc """
  Receives expected data from server on the specified session channel (see receive_response/4).
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), End :: fun((string()) -> boolean()), Data :: string(), Reason :: term(); (SSH, ChannelId, Timeout) -> {ok, Data} | {timeout, Data} | {error, Reason} when SSH :: connection(), ChannelId :: ssh_channel_id(), Timeout :: timeout(), Data :: string(), Reason :: term()`.
  """.
  -spec receive_response(SSH, ChannelId, End) -> {ok, Data} | {timeout, Data} | {error, Reason}.

  -doc """
  Receives expected data from server on the specified session channel.
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), End :: close | timeout | fun((string()) -> boolean()), Timeout :: timeout(), Data :: string(), Reason :: term()`.
  """.
  -spec receive_response(SSH, ChannelId, End, Timeout) -> {ok, Data} | {timeout, Data} | {error, Reason}.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), OldName :: file:filename(), NewName :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec rename(SSH, OldName, NewName) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), OldName :: file:filename(), NewName :: file:filename(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec rename(SSH, Server, OldName, NewName) -> Result.

  -doc """
  Equivalent to send(SSH, ChannelId, 0, Data, DefaultTimeout).
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Data :: iodata(), Reason :: term()`.
  """.
  -spec send(SSH, ChannelId, Data) -> ok | {error, Reason}.

  -doc """
  Sends data to server on specified session channel (see send/5).
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Data :: iodata(), Timeout :: timeout(), Reason :: term(); (SSH, ChannelId, Type, Data) -> ok | {error, Reason} when SSH :: connection(), ChannelId :: ssh_channel_id(), Type :: ssh_data_type_code(), Data :: iodata(), Reason :: term()`.
  """.
  -spec send(SSH, ChannelId, Data, Timeout) -> ok | {error, Reason}.

  -doc """
  Sends data to server on specified session channel.
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Type :: ssh_data_type_code(), Data :: iodata(), Timeout :: timeout(), Reason :: term()`.
  """.
  -spec send(SSH, ChannelId, Type, Data, Timeout) -> ok | {error, Reason}.

  -doc """
  Equivalent to send_and_receive(SSH, ChannelId, 0, Data, close, DefaultTimeout).
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Data :: iodata(), ReceivedData :: string(), Reason :: term()`.
  """.
  -spec send_and_receive(SSH, ChannelId, Data) -> {ok, ReceivedData} | {timeout, ReceivedData} | {error, Reason}.

  -doc """
  Sends data to server on specified session channel and waits to receive the server response (see send_and_receive/6).
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Data :: iodata(), End :: close | timeout | fun((string()) -> boolean()), ReceivedData :: string(), Reason :: term(); (SSH, ChannelId, Data, Timeout) -> {ok, ReceivedData} | {timeout, ReceivedData} | {error, Reason} when SSH :: connection(), ChannelId :: ssh_channel_id(), Data :: iodata(), Timeout :: timeout(), ReceivedData :: string(), Reason :: term(); (SSH, ChannelId, Type, Data) -> {ok, ReceivedData} | {timeout, ReceivedData} | {error, Reason} when SSH :: connection(), ChannelId :: ssh_channel_id(), Type :: ssh_data_type_code(), Data :: iodata(), ReceivedData :: string(), Reason :: term()`.
  """.
  -spec send_and_receive(SSH, ChannelId, Data, End) -> {ok, ReceivedData} | {timeout, ReceivedData} | {error, Reason}.

  -doc """
  Sends data to server on specified session channel and waits to receive the server response (see send_and_receive/6).
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Data :: iodata(), End :: close | timeout | fun((string()) -> boolean()), Timeout :: timeout(), ReceivedData :: string(), Reason :: term(); (SSH, ChannelId, Type, Data, Timeout) -> {ok, ReceivedData} | {timeout, ReceivedData} | {error, Reason} when SSH :: connection(), ChannelId :: ssh_channel_id(), Type :: ssh_data_type_code(), Data :: iodata(), Timeout :: timeout(), ReceivedData :: string(), Reason :: term(); (SSH, ChannelId, Type, Data, End) -> {ok, ReceivedData} | {timeout, ReceivedData} | {error, Reason} when SSH :: connection(), ChannelId :: ssh_channel_id(), Type :: ssh_data_type_code(), Data :: iodata(), End :: close | timeout | fun((string()) -> boolean()), ReceivedData :: string(), Reason :: term()`.
  """.
  -spec send_and_receive(SSH, ChannelId, Data, End, Timeout) -> {ok, ReceivedData} | {timeout, Data} | {error, Reason}.

  -doc """
  Sends data to server on specified session channel and waits to receive the server response.
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Type :: ssh_data_type_code(), Data :: iodata(), End :: close | timeout | fun((string()) -> boolean()), Timeout :: timeout(), ReceivedData :: string(), Reason :: term()`.
  """.
  -spec send_and_receive(SSH, ChannelId, Type, Data, End, Timeout) -> {ok, ReceivedData} | {timeout, ReceivedData} | {error, Reason}.

  -doc """
  Closes an SSH session channel.
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Reason :: term()`.
  """.
  -spec session_close(SSH, ChannelId) -> ok | {error, Reason}.

  -doc """
  Equivalent to session_open(SSH, DefaultTimeout).
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Reason :: term()`.
  """.
  -spec session_open(SSH) -> {ok, ChannelId} | {error, Reason}.

  -doc """
  Opens a channel for an SSH session.
  Types: `SSH :: connection(), Timeout :: timeout(), ChannelId :: ssh_channel_id(), Reason :: term()`.
  """.
  -spec session_open(SSH, Timeout) -> {ok, ChannelId} | {error, Reason}.

  -doc """
  Starts an SFTP session on an already existing SSH connection. Server identifies the new session and must be specified whenever SFTP requests are to be sent.
  Types: `SSH :: connection(), Server :: pid(), Reason :: term()`.
  """.
  -spec sftp_connect(SSH) -> {ok, Server} | {error, Reason}.

  -doc """
  Equivalent to shell(SSH, ChannelId, DefaultTimeout).
  Types: `SSH :: connection(), ChannelId :: ssh:ssh_channel_id(), Result :: ok | {error, term()}`.
  """.
  -spec shell(SSH, ChannelId) -> Result.

  -doc """
  Requests that the user's default shell (typically defined in /etc/passwd in Unix systems) is executed at the server end.
  Types: `SSH :: connection(), ChannelId :: ssh:ssh_channel_id(), Timeout :: timeout(), Result :: ok | {error, term()}`.
  """.
  -spec shell(SSH, ChannelId, Timeout) -> Result.

  -doc """
  Equivalent to subsystem(SSH, Channel, Subsystem, DefaultTimeout).
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Subsystem :: string(), Status :: success | failure, Reason :: term()`.
  """.
  -spec subsystem(SSH, ChannelId, Subsystem) -> Status | {error, Reason}.

  -doc """
  Sends a request to execute a predefined subsystem.
  Types: `SSH :: connection(), ChannelId :: ssh_channel_id(), Subsystem :: string(), Timeout :: timeout(), Status :: success | failure, Reason :: term()`.
  """.
  -spec subsystem(SSH, ChannelId, Subsystem, Timeout) -> Status | {error, Reason}.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Handle :: term(), Data :: iodata(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec write(SSH, Handle, Data) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Handle :: term(), Data :: iodata(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec write(SSH, Server, Handle, Data) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), File :: file:filename(), Iolist :: iodata(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec write_file(SSH, File, Iolist) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), File :: file:filename(), Iolist :: iodata(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec write_file(SSH, Server, File, Iolist) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Name :: file:filename(), Info :: file:file_info(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec write_file_info(SSH, Name, Info) -> Result.

  -doc """
  For information and other types, see ssh_sftp.
  Types: `SSH :: connection(), Server :: pid(), Name :: file:filename(), Info :: file:file_info(), Result :: ok | {error, Reason}, Reason :: term()`.
  """.
  -spec write_file_info(SSH, Server, Name, Info) -> Result.
