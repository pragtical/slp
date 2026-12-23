-doc """
Erlang/OTP tftp module. Call its exports as `tftp:Function(Args)`.
""".
-module(tftp).

  -doc """
  Changes configuration a TFTP Server
  Types: `Options :: [connection_option()], Pid :: pid(), Reason :: term()`.
  """.
  -spec change_config(Options) -> {ok, Pid} | {error, Reason}.

  -doc """
  Returns information about all TFTP server.
  Types: `Options :: [connection_option()], Pid :: pid(), Reason :: term()`.
  """.
  -spec info(Options) -> {ok, Pid} | {error, Reason}.

  -doc """
  Reads a (virtual) file RemoteFilename from a TFTP server.
  Types: `RemoteFilename :: file:filename(), LocalFilename :: file:filename_all() | binary, Options :: [connection_option()], LastCallbackState :: term(), Reason :: term()`.
  """.
  -spec read_file(RemoteFilename, LocalFilename, Options) -> {ok, LastCallbackState} | {error, Reason}.

  -doc """
  Starts a daemon process listening for UDP packets on a port.
  Types: `Options :: [connection_option()], Pid :: pid(), Reason :: term()`.
  """.
  -spec start(Options) -> {ok, Pid} | {error, Reason}.

  -doc """
  Writes a (virtual) file RemoteFilename to a TFTP server.
  Types: `RemoteFilename :: file:filename(), LocalFilename :: file:filename_all() | binary, Options :: [connection_option()], LastCallbackState :: term(), Reason :: term()`.
  """.
  -spec write_file(RemoteFilename, LocalFilename, Options) -> {ok, LastCallbackState} | {error, Reason}.
