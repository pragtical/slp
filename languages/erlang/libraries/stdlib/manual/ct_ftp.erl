-doc """
Erlang/OTP common_test module. Call its exports as `ct_ftp:Function(Args)`.
""".
-module(ct_ftp).

  -doc """
  Changes directory on remote host.
  Types: `Connection :: connection(), Dir :: file:filename(), Reason :: term()`.
  """.
  -spec cd(Connection, Dir) -> ok | {error, Reason}.

  -doc """
  Closes the FTP connection.
  Types: `Connection :: connection(), Reason :: term()`.
  """.
  -spec close(Connection) -> ok | {error, Reason}.

  -doc """
  Deletes a file on remote host.
  Types: `Connection :: connection(), File :: file:filename(), Reason :: term()`.
  """.
  -spec delete(Connection, File) -> ok | {error, Reason}.

  -doc """
  Opens an FTP connection and fetches a file from the remote host.
  Types: `KeyOrName :: ct:key_or_name(), RemoteFile :: file:filename(), LocalFile :: file:filename(), Reason :: term()`.
  """.
  -spec get(KeyOrName, RemoteFile, LocalFile) -> ok | {error, Reason}.

  -doc """
  Lists directory Dir.
  Types: `Connection :: connection(), Dir :: file:filename(), Listing :: string(), Reason :: term()`.
  """.
  -spec ls(Connection, Dir) -> {ok, Listing} | {error, Reason}.

  -doc """
  Opens an FTP connection to the specified node.
  Types: `KeyOrName :: ct:key_or_name(), Handle :: handle(), Reason :: term()`.
  """.
  -spec open(KeyOrName) -> {ok, Handle} | {error, Reason}.

  -doc """
  Opens an FTP connection and sends a file to the remote host.
  Types: `KeyOrName :: ct:key_or_name(), LocalFile :: file:filename(), RemoteFile :: file:filename(), Reason :: term()`.
  """.
  -spec put(KeyOrName, LocalFile, RemoteFile) -> ok | {error, Reason}.

  -doc """
  Fetches a file over FTP.
  Types: `Connection :: connection(), RemoteFile :: file:filename(), Reason :: term()`.
  """.
  -spec recv(Connection, RemoteFile) -> ok | {error, Reason}.

  -doc """
  Fetches a file over FTP.
  Types: `Connection :: connection(), RemoteFile :: file:filename(), LocalFile :: file:filename(), Reason :: term()`.
  """.
  -spec recv(Connection, RemoteFile, LocalFile) -> ok | {error, Reason}.

  -doc """
  Sends a file over FTP.
  Types: `Connection :: connection(), LocalFile :: file:filename(), Reason :: term()`.
  """.
  -spec send(Connection, LocalFile) -> ok | {error, Reason}.

  -doc """
  Sends a file over FTP.
  Types: `Connection :: connection(), LocalFile :: file:filename(), RemoteFile :: file:filename(), Reason :: term()`.
  """.
  -spec send(Connection, LocalFile, RemoteFile) -> ok | {error, Reason}.

  -doc """
  Changes the file transfer type.
  Types: `Connection :: connection(), Type :: ascii | binary, Reason :: term()`.
  """.
  -spec type(Connection, Type) -> ok | {error, Reason}.
