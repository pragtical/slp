-doc """
Erlang/OTP ftp module. Call its exports as `ftp:Function(Args)`.
""".
-module(ftp).

  -doc """
  Sets the account for an operation, if needed.
  """.
  -spec account(Client :: client(), Acc :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Equivalent to append/3.
  """.
  -spec append(Client :: client(), LocalFileName :: file:filename()) -> ok | {error, Reason :: term()}.

  -doc """
  Transfers the file LocalFile to the remote server. If RemoteFile is specified, the name of the remote file that the file is appended to is set to RemoteFile, otherwise to LocalFile. If the file does not exists, it is created.
  """.
  -spec append(Pid :: pid(), LocalFileName :: file:filename(), RemoteFileName :: file:filename()) -> ok | {error, Reason :: term()}.

  -doc """
  Transfers the binary Bin to the remote server and appends it to the file RemoteFile. If the file does not exist, it is created.
  """.
  -spec append_bin(Pid :: pid(), Bin :: binary(), RemoteFile :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Transfers the chunk Bin to the remote server, which appends it to the file specified in the call to append_chunk_start/2.
  """.
  -spec append_chunk(Client :: client(), Bin :: binary()) -> ok | {error, Reason :: term()}.

  -doc """
  Stops transfer of chunks for appending to the remote server. The file at the remote server, specified in the call to append_chunk_start/2, is closed by the server.
  """.
  -spec append_chunk_end(Client :: client()) -> ok | {error, Reason :: term()}.

  -doc """
  Starts the transfer of chunks for appending to the file RemoteFile at the remote server. If the file does not exist, it is created.
  """.
  -spec append_chunk_start(Client :: client(), RemoteFile :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Changes the working directory at the remote server to Dir.
  """.
  -spec cd(Client :: client(), Dir :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Ends an FTP session, created using function open.
  """.
  -spec close(Client :: client()) -> ok.

  -doc """
  Deletes the file File at the remote server.
  """.
  -spec delete(Client :: client(), File :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Given an error return value {error, AtomReason}, this function returns a readable string describing the error.
  """.
  -spec formaterror(Tag :: atom() | {error, atom()}) -> string().

  -doc """
  Changes the working directory to Dir for the local client.
  """.
  -spec lcd(Client :: client(), Dir :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Returns the current working directory at the local client.
  """.
  -spec lpwd(Client :: client()) -> {ok, Dir :: string()}.

  -doc """
  Equivalent to ls/2.
  """.
  -spec ls(Client :: client()) -> {ok, Listing :: string()} | {error, Reason :: term()}.

  -doc """
  Returns a list of files in long format.
  """.
  -spec ls(Client :: client(), Dir :: string()) -> {ok, Listing :: string()} | {error, Reason :: term()}.

  -doc """
  Creates the directory Dir at the remote server.
  """.
  -spec mkdir(Client :: client(), Dir :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Equivalent to nlist/2.
  """.
  -spec nlist(Client :: client()) -> {ok, Listing :: string()} | {error, Reason :: term()}.

  -doc """
  Returns a list of files in short format.
  """.
  -spec nlist(Client :: client(), Pathname :: string()) -> {ok, Listing :: string()} | {error, Reason :: term()}.

  -doc """
  Equivalent to open/2.
  """.
  -spec open(Host :: inet:hostname() | inet:ip_address()) -> {ok, Client :: client()} | {error, Reason :: term()}.

  -doc """
  Starts a FTP client process and opens a session with the FTP server at Host.
  Types: `Opts :: [Opt], Opt :: StartOption | OpenOption, StartOption :: {verbose, Verbose} | {debug, Debug}, Verbose :: boolean(), Debug :: disable | debug | trace, OpenOption :: {ipfamily, IpFamily} | {port, Port :: port()} | {mode, Mode} | {tls, TLSOptions :: [ssl:tls_option()]} | {tls_sec_method, TLSSecMethod :: ftps | ftpes} | {tls_ctrl_session_reuse, TLSSessionReuse :: boolean()} | {timeout, Timeout :: timeout()} | {dtimeout, DTimeout :: timeout()} | {progress, Progress} | {sock_ctrl, SocketCtrls} | {sock_data_act, [SocketControl]} | {sock_data_pass, [SocketControl]}, SocketCtrls :: [SocketControl], IpFamily :: inet | inet6 | inet6fb4, Mode :: active | passive, Module :: atom(), Function :: atom(), InitialData :: term(), Progress :: ignore | {Module, Function, InitialData}, SocketControl :: gen_tcp:option()`.
  """.
  -spec open(Host :: string() | inet:ip_address(), Opts) -> {ok, Client :: client()} | {error, Reason :: term()}.

  -doc """
  Returns the current working directory at the remote server.
  """.
  -spec pwd(Client :: client()) -> {ok, Dir :: string()} | {error, Reason :: term()}.

  -doc """
  Call `ftp:quote(Client :: client(), Cmd :: string())` in the ftp module.
  """.
  -spec quote(Client :: client(), Cmd :: string()) -> [FTPLine :: string()].

  -doc """
  Equivalent to recv/3.
  """.
  -spec recv(Client :: client(), RemoteFileName :: file:filename()) -> ok | {error, Reason :: term()}.

  -doc """
  Transfers the file RemoteFileName from the remote server to the file system of the local client. If LocalFileName is specified, the local file will be LocalFileName, otherwise RemoteFileName.
  """.
  -spec recv(Pid :: pid(), RemoteFileName :: file:filename(), LocalFileName :: file:filename()) -> ok | {error, Reason :: term()}.

  -doc """
  Transfers the file RemoteFile from the remote server and receives it as a binary.
  """.
  -spec recv_bin(Pid :: pid(), RemoteFile :: string()) -> {ok, Bin :: binary()} | {error, Reason :: term()}.

  -doc """
  Receives a chunk of the remote file (RemoteFile of recv_chunk_start). The return values have the following meaning:
  """.
  -spec recv_chunk(Client :: client()) -> ok | {ok, Bin :: binary()} | {error, Reason :: term()}.

  -doc """
  Starts transfer of the file RemoteFile from the remote server.
  """.
  -spec recv_chunk_start(Pid :: pid(), RemoteFile :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Renames Old to New at the remote server.
  """.
  -spec rename(Client :: client(), Old :: string(), New :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Removes directory Dir at the remote server.
  """.
  -spec rmdir(Client :: client(), Dir :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Equivalent to send/3.
  """.
  -spec send(Client :: client(), LocalFileName :: file:filename()) -> ok | {error, Reason :: term()}.

  -doc """
  Transfers the file LocalFileName to the remote server. If RemoteFileName is specified, the name of the remote file is set to RemoteFileName, otherwise to LocalFileName.
  """.
  -spec send(Pid :: pid(), LocalFileName :: file:filename(), RemoteFileName :: file:filename()) -> ok | {error, Reason :: term()}.

  -doc """
  Transfers the binary Bin into the file RemoteFile at the remote server.
  """.
  -spec send_bin(Client :: client(), Bin :: binary(), RemoteFile :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Transfers the chunk Bin to the remote server, which writes it into the file specified in the call to send_chunk_start/2.
  """.
  -spec send_chunk(Client :: client(), Bin :: binary()) -> ok | {error, Reason :: term()}.

  -doc """
  Stops transfer of chunks to the remote server. The file at the remote server, specified in the call to send_chunk_start/2 is closed by the server.
  """.
  -spec send_chunk_end(Client :: client()) -> ok | {error, Reason :: term()}.

  -doc """
  Starts transfer of chunks into the file RemoteFile at the remote server.
  """.
  -spec send_chunk_start(Client :: client(), RemoteFile :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Sets the file transfer type to ascii or binary. When an FTP session is opened, the default transfer type of the server is used, most often ascii, which is default according to RFC 959.
  """.
  -spec type(Client :: client(), Type :: ascii | binary) -> ok | {error, Reason :: term()}.

  -doc """
  Performs login of User with Pass.
  """.
  -spec user(Pid :: pid(), User :: string(), Pass :: string()) -> ok | {error, Reason :: term()}.

  -doc """
  Performs login of User with Pass to the account specified by Account.
  """.
  -spec user(Pid :: pid(), User :: string(), Pass :: string(), Account :: string()) -> ok | {error, Reason :: term()}.
