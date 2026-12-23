-doc """
Erlang/OTP erts module. Call its exports as `erl_prim_loader:Function(Args)`.
""".
-module(erl_prim_loader).

  -doc """
  Use of this function is deprecated in favor of read_file/1.
  Types: `Filename :: atom() | string(), Bin :: binary(), FullName :: string()`.
  """.
  -spec get_file(Filename) -> {ok, Bin, FullName} | error.

  -doc """
  Use of this function is deprecated in favor of code:get_path/0.
  Types: `Path :: [Dir :: string()]`.
  """.
  -spec get_path() -> {ok, Path}.

  -doc """
  Lists all the files in a directory.
  Types: `Dir :: string(), Filenames :: [Filename :: string()]`.
  """.
  -spec list_dir(Dir) -> {ok, Filenames} | error.

  -doc """
  Reads a file using the low-level loader.
  Types: `Filename :: string(), Bin :: binary()`.
  """.
  -spec read_file(Filename) -> {ok, Bin} | error.

  -doc """
  Retrieves information about a file.
  Types: `Filename :: string(), FileInfo :: file:file_info()`.
  """.
  -spec read_file_info(Filename) -> {ok, FileInfo} | error.

  -doc """
  Works like read_file_info/1 except that if Filename is a symbolic link, information about the link is returned in the file_info record and the type field of the record is set to symlink.
  Types: `Filename :: string(), FileInfo :: file:file_info()`.
  """.
  -spec read_link_info(Filename) -> {ok, FileInfo} | error.

  -doc """
  Sets the path of the loader if init interprets a path command in the start script.
  Types: `Path :: [Dir :: string()]`.
  """.
  -spec set_path(Path) -> ok.
