-doc """
Erlang/OTP ssh module. Call its exports as `ssh_sftp:Function(Args)`.
""".
-module(ssh_sftp).

  -doc """
  The apread/4 function reads from a specified position, combining the position/3 and aread/3 functions.
  Types: `ChannelPid :: pid(), Handle :: term(), Position :: integer(), Len :: integer(), Error :: {error, reason()}, N :: term()`.
  """.
  -spec apread(ChannelPid, Handle, Position, Len) -> {async, N} | Error.

  -doc """
  The apwrite/4 function writes to a specified position, combining the position/3 and awrite/3 functions.
  Types: `ChannelPid :: pid(), Handle :: term(), Position :: integer(), Data :: binary(), Error :: {error, reason()}, N :: term()`.
  """.
  -spec apwrite(ChannelPid, Handle, Position, Data) -> {async, N} | Error.

  -doc """
  Reads from an open file, without waiting for the result. If the handle is valid, the function returns {async, N}, where N is a term guaranteed to be unique between calls of aread. The actual data is sent as a message to the calling process. This message has the form {async_reply, N, Result}, where Result is the result from the read, either {ok, Data}, eof, or {error, reason()}.
  Types: `ChannelPid :: pid(), Handle :: term(), Len :: integer(), Error :: {error, reason()}, N :: term()`.
  """.
  -spec aread(ChannelPid, Handle, Len) -> {async, N} | Error.

  -doc """
  Writes to an open file, without waiting for the result. If the handle is valid, the function returns {async, N}, where N is a term guaranteed to be unique between calls of awrite. The result of the write operation is sent as a message to the calling process. This message has the form {async_reply, N, Result}, where Result is the result from the write, either ok, or {error, reason()}.
  Types: `ChannelPid :: pid(), Handle :: term(), Data :: binary(), Error :: {error, reason()}, N :: term()`.
  """.
  -spec awrite(ChannelPid, Handle, Data) -> {async, N} | Error.

  -doc """
  Equivalent to close/3.
  Types: `ChannelPid :: pid(), Handle :: term(), Error :: {error, reason()}`.
  """.
  -spec close(ChannelPid, Handle) -> ok | Error.

  -doc """
  Closes a handle to an open file or directory on the server.
  Types: `ChannelPid :: pid(), Handle :: term(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec close(ChannelPid, Handle, Timeout) -> ok | Error.

  -doc """
  Equivalent to del_dir/3.
  Types: `ChannelPid :: pid(), Name :: string(), Error :: {error, reason()}`.
  """.
  -spec del_dir(ChannelPid, Name) -> ok | Error.

  -doc """
  Deletes a directory specified by Name. The directory must be empty before it can be successfully deleted.
  Types: `ChannelPid :: pid(), Name :: string(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec del_dir(ChannelPid, Name, Timeout) -> ok | Error.

  -doc """
  Equivalent to delete/3.
  Types: `ChannelPid :: pid(), Name :: string(), Error :: {error, reason()}`.
  """.
  -spec delete(ChannelPid, Name) -> ok | Error.

  -doc """
  Deletes the file specified by Name.
  Types: `ChannelPid :: pid(), Name :: string(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec delete(ChannelPid, Name, Timeout) -> ok | Error.

  -doc """
  Equivalent to list_dir/3.
  Types: `ChannelPid :: pid(), Path :: string(), FileNames :: [FileName], FileName :: string(), Error :: {error, reason()}`.
  """.
  -spec list_dir(ChannelPid, Path) -> {ok, FileNames} | Error.

  -doc """
  Lists the given directory on the server, returning the filenames as a list of strings.
  Types: `ChannelPid :: pid(), Path :: string(), Timeout :: timeout(), FileNames :: [FileName], FileName :: string(), Error :: {error, reason()}`.
  """.
  -spec list_dir(ChannelPid, Path, Timeout) -> {ok, FileNames} | Error.

  -doc """
  Equivalent to make_dir/3.
  Types: `ChannelPid :: pid(), Name :: string(), Error :: {error, reason()}`.
  """.
  -spec make_dir(ChannelPid, Name) -> ok | Error.

  -doc """
  Creates a directory specified by Name. Name must be a full path to a new directory. The directory can only be created in an existing directory.
  Types: `ChannelPid :: pid(), Name :: string(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec make_dir(ChannelPid, Name, Timeout) -> ok | Error.

  -doc """
  Equivalent to make_symlink/4.
  Types: `ChannelPid :: pid(), Name :: string(), Target :: string(), Error :: {error, reason()}`.
  """.
  -spec make_symlink(ChannelPid, Name, Target) -> ok | Error.

  -doc """
  Creates a symbolic link pointing to Target with the name Name.
  Types: `ChannelPid :: pid(), Name :: string(), Target :: string(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec make_symlink(ChannelPid, Name, Target, Timeout) -> ok | Error.

  -doc """
  Equivalent to open/4.
  Types: `ChannelPid :: pid(), Name :: string(), Mode :: [read | write | append | binary | raw], Handle :: term(), Error :: {error, reason()}`.
  """.
  -spec open(ChannelPid, Name, Mode) -> {ok, Handle} | Error.

  -doc """
  Opens a file on the server and returns a handle, which can be used for reading or writing.
  Types: `ChannelPid :: pid(), Name :: string(), Mode :: [read | write | append | binary | raw], Timeout :: timeout(), Handle :: term(), Error :: {error, reason()}`.
  """.
  -spec open(ChannelPid, Name, Mode, Timeout) -> {ok, Handle} | Error.

  -doc """
  Equivalent to open_tar/4.
  Types: `ChannelPid :: pid(), Path :: string(), Mode :: [read | write | {crypto, tar_crypto_spec()}], Handle :: term(), Error :: {error, reason()}`.
  """.
  -spec open_tar(ChannelPid, Path, Mode) -> {ok, Handle} | Error.

  -doc """
  Opens a handle to a tar file on the server, associated with ChannelPid. The handle can be used for remote tar creation and extraction. The actual writing and reading is performed by calls to erl_tar:add/3,4 and erl_tar:extract/2. Note: The erl_tar:init/3 function should not be called, that one is called by this open_tar function.
  Types: `ChannelPid :: pid(), Path :: string(), Mode :: [read | write | {crypto, tar_crypto_spec()}], Timeout :: timeout(), Handle :: term(), Error :: {error, reason()}`.
  """.
  -spec open_tar(ChannelPid, Path, Mode, Timeout) -> {ok, Handle} | Error.

  -doc """
  Equivalent to opendir/3.
  Types: `ChannelPid :: pid(), Path :: string(), Handle :: term(), Error :: {error, reason()}`.
  """.
  -spec opendir(ChannelPid, Path) -> {ok, Handle} | Error.

  -doc """
  Opens a handle to a directory on the server. The handle can be used for reading directory contents.
  Types: `ChannelPid :: pid(), Path :: string(), Timeout :: timeout(), Handle :: term(), Error :: {error, reason()}`.
  """.
  -spec opendir(ChannelPid, Path, Timeout) -> {ok, Handle} | Error.

  -doc """
  Equivalent to position/4.
  Types: `ChannelPid :: pid(), Handle :: term(), Location :: Offset | {bof, Offset} | {cur, Offset} | {eof, Offset} | bof | cur | eof, Offset :: integer(), NewPosition :: integer(), Error :: {error, reason()}`.
  """.
  -spec position(ChannelPid, Handle, Location) -> {ok, NewPosition} | Error.

  -doc """
  Sets the file position of the file referenced by Handle. Returns {ok, NewPosition} (as an absolute offset) if successful, otherwise {error, reason()}. Location is one of the following:
  Types: `ChannelPid :: pid(), Handle :: term(), Location :: Offset | {bof, Offset} | {cur, Offset} | {eof, Offset} | bof | cur | eof, Timeout :: timeout(), Offset :: integer(), NewPosition :: integer(), Error :: {error, reason()}`.
  """.
  -spec position(ChannelPid, Handle, Location, Timeout) -> {ok, NewPosition} | Error.

  -doc """
  Equivalent to pread/5.
  Types: `ChannelPid :: pid(), Handle :: term(), Position :: integer(), Len :: integer(), Data :: string() | binary(), Error :: {error, reason()}`.
  """.
  -spec pread(ChannelPid, Handle, Position, Len) -> {ok, Data} | eof | Error.

  -doc """
  The pread/3,4 function reads from a specified position, combining the position/3 and read/3,4 functions.
  Types: `ChannelPid :: pid(), Handle :: term(), Position :: integer(), Len :: integer(), Timeout :: timeout(), Data :: string() | binary(), Error :: {error, reason()}`.
  """.
  -spec pread(ChannelPid, Handle, Position, Len, Timeout) -> {ok, Data} | eof | Error.

  -doc """
  Equivalent to pwrite/5.
  Types: `ChannelPid :: pid(), Handle :: term(), Position :: integer(), Data :: iolist(), Error :: {error, reason()}`.
  """.
  -spec pwrite(ChannelPid, Handle, Position, Data) -> ok | Error.

  -doc """
  The pwrite/3,4 function writes to a specified position, combining the position/3 and write/3,4 functions.
  Types: `ChannelPid :: pid(), Handle :: term(), Position :: integer(), Data :: iolist(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec pwrite(ChannelPid, Handle, Position, Data, Timeout) -> ok | Error.

  -doc """
  Equivalent to read/4.
  Types: `ChannelPid :: pid(), Handle :: term(), Len :: integer(), Data :: string() | binary(), Error :: {error, reason()}`.
  """.
  -spec read(ChannelPid, Handle, Len) -> {ok, Data} | eof | Error.

  -doc """
  Reads Len bytes from the file referenced by Handle. Returns {ok, Data}, eof, or {error, reason()}. If the file is opened with binary, Data is a binary, otherwise it is a string.
  Types: `ChannelPid :: pid(), Handle :: term(), Len :: integer(), Timeout :: timeout(), Data :: string() | binary(), Error :: {error, reason()}`.
  """.
  -spec read(ChannelPid, Handle, Len, Timeout) -> {ok, Data} | eof | Error.

  -doc """
  Equivalent to read_file/3.
  Types: `ChannelPid :: pid(), File :: string(), Data :: binary(), Error :: {error, reason()}`.
  """.
  -spec read_file(ChannelPid, File) -> {ok, Data} | Error.

  -doc """
  Reads a file from the server, and returns the data in a binary.
  Types: `ChannelPid :: pid(), File :: string(), Data :: binary(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec read_file(ChannelPid, File, Timeout) -> {ok, Data} | Error.

  -doc """
  Equivalent to read_file_info/3.
  Types: `ChannelPid :: pid(), Name :: string(), FileInfo :: file:file_info(), Error :: {error, reason()}`.
  """.
  -spec read_file_info(ChannelPid, Name) -> {ok, FileInfo} | Error.

  -doc """
  Returns a file_info record from the file system object specified by Name or Handle. See file:read_file_info/2 for information about the record.
  Types: `ChannelPid :: pid(), Name :: string(), Timeout :: timeout(), FileInfo :: file:file_info(), Error :: {error, reason()}`.
  """.
  -spec read_file_info(ChannelPid, Name, Timeout) -> {ok, FileInfo} | Error.

  -doc """
  Equivalent to read_link/3.
  Types: `ChannelPid :: pid(), Name :: string(), Target :: string(), Error :: {error, reason()}`.
  """.
  -spec read_link(ChannelPid, Name) -> {ok, Target} | Error.

  -doc """
  Reads the link target from the symbolic link specified by name.
  Types: `ChannelPid :: pid(), Name :: string(), Target :: string(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec read_link(ChannelPid, Name, Timeout) -> {ok, Target} | Error.

  -doc """
  Equivalent to read_link_info/3.
  Types: `ChannelPid :: pid(), Name :: string(), FileInfo :: file:file_info(), Error :: {error, reason()}`.
  """.
  -spec read_link_info(ChannelPid, Name) -> {ok, FileInfo} | Error.

  -doc """
  Returns a file_info record from the symbolic link specified by Name or Handle. See file:read_link_info/2 for information about the record.
  Types: `ChannelPid :: pid(), Name :: string(), FileInfo :: file:file_info(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec read_link_info(ChannelPid, Name, Timeout) -> {ok, FileInfo} | Error.

  -doc """
  Equivalent to rename/4.
  Types: `ChannelPid :: pid(), OldName :: string(), NewName :: string(), Error :: {error, reason()}`.
  """.
  -spec rename(ChannelPid, OldName, NewName) -> ok | Error.

  -doc """
  Renames a file named OldName and gives it the name NewName.
  Types: `ChannelPid :: pid(), OldName :: string(), NewName :: string(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec rename(ChannelPid, OldName, NewName, Timeout) -> ok | Error.

  -doc """
  Equivalent to start_channel/2.
  """.
  -spec start_channel(ssh:open_socket() | ssh:connection_ref() | ssh:host()) -> {ok, pid()} | {ok, pid(), ssh:connection_ref()} | {error, reason()}.

  -doc """
  Starts new ssh channel for communicating with the SFTP server.
  """.
  -spec start_channel(ssh:open_socket(), [ssh:client_option() | sftp_option()]) -> {ok, pid(), ssh:connection_ref()} | {error, reason()}; (ssh:connection_ref(), [ssh:client_option() | sftp_option()]) -> {ok, pid()} | {ok, pid(), ssh:connection_ref()} | {error, reason()}; (ssh:host(), [ssh:client_option() | sftp_option()]) -> {ok, pid(), ssh:connection_ref()} | {error, reason()}.

  -doc """
  Starts new ssh connection and channel for communicating with the SFTP server.
  """.
  -spec start_channel(ssh:host(), inet:port_number(), [ssh:client_option() | sftp_option()]) -> {ok, pid(), ssh:connection_ref()} | {error, reason()}.

  -doc """
  Stops an SFTP channel. Does not close the SSH connection. Use ssh:close/1 to close it.
  Types: `ChannelPid :: pid()`.
  """.
  -spec stop_channel(ChannelPid) -> ok.

  -doc """
  Equivalent to write/4.
  Types: `ChannelPid :: pid(), Handle :: term(), Data :: iodata(), Error :: {error, reason()}`.
  """.
  -spec write(ChannelPid, Handle, Data) -> ok | Error.

  -doc """
  Writes data to the file referenced by Handle. The file is to be opened with write or append flag. Returns ok if successful or {error, reason()} otherwise.
  Types: `ChannelPid :: pid(), Handle :: term(), Data :: iodata(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec write(ChannelPid, Handle, Data, Timeout) -> ok | Error.

  -doc """
  Equivalent to write_file/4.
  Types: `ChannelPid :: pid(), File :: string(), Data :: iodata(), Error :: {error, reason()}`.
  """.
  -spec write_file(ChannelPid, File, Data) -> ok | Error.

  -doc """
  Writes a file to the server. The file is created if it does not exist but overwritten if it exists.
  Types: `ChannelPid :: pid(), File :: string(), Data :: iodata(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec write_file(ChannelPid, File, Data, Timeout) -> ok | Error.

  -doc """
  Equivalent to write_file_info/4.
  Types: `ChannelPid :: pid(), Name :: string(), FileInfo :: file:file_info(), Error :: {error, reason()}`.
  """.
  -spec write_file_info(ChannelPid, Name, FileInfo) -> ok | Error.

  -doc """
  Writes file information from a file_info record to the file specified by Name. See file:write_file_info/2,3 for information about the record.
  Types: `ChannelPid :: pid(), Name :: string(), FileInfo :: file:file_info(), Timeout :: timeout(), Error :: {error, reason()}`.
  """.
  -spec write_file_info(ChannelPid, Name, FileInfo, Timeout) -> ok | Error.
