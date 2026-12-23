-doc """
Erlang/OTP kernel module. Call its exports as `file:Function(Args)`.
""".
-module(file).

  -doc """
  advise/4 can be used to announce an intention to access file data in a specific pattern in the future, thus allowing the operating system to perform appropriate optimizations.
  Types: `IoDevice :: io_device(), Offset :: integer(), Length :: integer(), Advise :: posix_file_advise(), Reason :: posix() | badarg`.
  """.
  -spec advise(IoDevice, Offset, Length, Advise) -> ok | {error, Reason}.

  -doc """
  allocate/3 can be used to preallocate space for a file.
  Types: `File :: io_device(), Offset :: non_neg_integer(), Length :: non_neg_integer()`.
  """.
  -spec allocate(File, Offset, Length) -> ok | {error, posix()}.

  -doc """
  Changes group of a file. See write_file_info/2.
  Types: `Filename :: name_all(), Gid :: integer(), Reason :: posix() | badarg`.
  """.
  -spec change_group(Filename, Gid) -> ok | {error, Reason}.

  -doc """
  Changes permissions of a file. See write_file_info/2.
  Types: `Filename :: name_all(), Mode :: integer(), Reason :: posix() | badarg`.
  """.
  -spec change_mode(Filename, Mode) -> ok | {error, Reason}.

  -doc """
  Changes owner of a file. See write_file_info/2.
  Types: `Filename :: name_all(), Uid :: integer(), Reason :: posix() | badarg`.
  """.
  -spec change_owner(Filename, Uid) -> ok | {error, Reason}.

  -doc """
  Changes owner and group of a file. See write_file_info/2.
  Types: `Filename :: name_all(), Uid :: integer(), Gid :: integer(), Reason :: posix() | badarg`.
  """.
  -spec change_owner(Filename, Uid, Gid) -> ok | {error, Reason}.

  -doc """
  Changes the modification and access times of a file. See write_file_info/2.
  Types: `Filename :: name_all(), Mtime :: date_time(), Reason :: posix() | badarg`.
  """.
  -spec change_time(Filename, Mtime) -> ok | {error, Reason}.

  -doc """
  Changes the modification and last access times of a file. See write_file_info/2.
  Types: `Filename :: name_all(), Atime :: date_time(), Mtime :: date_time(), Reason :: posix() | badarg`.
  """.
  -spec change_time(Filename, Atime, Mtime) -> ok | {error, Reason}.

  -doc """
  Closes the file referenced by IoDevice. It mostly returns ok, except for some severe errors such as out of memory.
  Types: `IoDevice :: io_device(), Reason :: posix() | badarg | terminated`.
  """.
  -spec close(IoDevice) -> ok | {error, Reason}.

  -doc """
  Reads Erlang terms, separated by ., from Filename. Returns one of the following:
  Types: `Filename :: name_all(), Terms :: [term()], Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec consult(Filename) -> {ok, Terms} | {error, Reason}.

  -doc """
  Equivalent to copy(Source, Destination, infinity).
  Types: `Source :: io_device() | Filename | {Filename, Modes}, Destination :: io_device() | Filename | {Filename, Modes}, Filename :: name_all(), Modes :: [mode()], BytesCopied :: non_neg_integer(), Reason :: posix() | badarg | terminated`.
  """.
  -spec copy(Source, Destination) -> {ok, BytesCopied} | {error, Reason}.

  -doc """
  Copies ByteCount bytes from Source to Destination. Source and Destination refer to either filenames or IO devices from, for example, open/2.
  Types: `Source :: io_device() | Filename | {Filename, Modes}, Destination :: io_device() | Filename | {Filename, Modes}, Filename :: name_all(), Modes :: [mode()], ByteCount :: non_neg_integer() | infinity, BytesCopied :: non_neg_integer(), Reason :: posix() | badarg | terminated`.
  """.
  -spec copy(Source, Destination, ByteCount) -> {ok, BytesCopied} | {error, Reason}.

  -doc """
  Ensures that any buffers kept by the operating system (not by the Erlang runtime system) are written to disk. In many ways it resembles fsync but it does not update some of the metadata of the file, such as the access time. On some platforms this function has no effect.
  Types: `IoDevice :: io_device(), Reason :: posix() | badarg | terminated`.
  """.
  -spec datasync(IoDevice) -> ok | {error, Reason}.

  -doc """
  Tries to delete directory Dir. The directory must be empty before it can be deleted. Returns ok if successful.
  Types: `Dir :: name_all(), Reason :: posix() | badarg`.
  """.
  -spec del_dir(Dir) -> ok | {error, Reason}.

  -doc """
  Deletes file or directory File. If File is a directory, its contents is first recursively deleted. Returns:
  Types: `File :: name_all(), Reason :: posix() | badarg`.
  """.
  -spec del_dir_r(File) -> ok | {error, Reason}.

  -doc """
  Equivalent to delete(Filename, []).
  Types: `Filename :: name_all(), Reason :: posix() | badarg`.
  """.
  -spec delete(Filename) -> ok | {error, Reason}.

  -doc """
  Tries to delete file Filename. Returns ok if successful.
  Types: `Filename :: name_all(), Opts :: [delete_option()], Reason :: posix() | badarg`.
  """.
  -spec delete(Filename, Opts) -> ok | {error, Reason}.

  -doc """
  Reads and evaluates Erlang expressions, separated by . (or ,, a sequence of expressions is also an expression) from Filename. The result of the evaluation is not returned; any expression sequence in the file must be there for its side effect.
  Types: `Filename :: name_all(), Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec eval(Filename) -> ok | {error, Reason}.

  -doc """
  The same as eval/1, but the variable bindings Bindings are used in the evaluation. For information about the variable bindings, see erl_eval.
  Types: `Filename :: name_all(), Bindings :: erl_eval:binding_struct(), Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec eval(Filename, Bindings) -> ok | {error, Reason}.

  -doc """
  Given the error reason returned by any function in this module, returns a descriptive string of the error in English.
  Types: `Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}, Chars :: string()`.
  """.
  -spec format_error(Reason) -> Chars.

  -doc """
  Returns {ok, Dir}, where Dir is the current working directory of the file server.
  Types: `Dir :: filename(), Reason :: posix()`.
  """.
  -spec get_cwd() -> {ok, Dir} | {error, Reason}.

  -doc """
  Returns {ok, Dir} or {error, Reason}, where Dir is the current working directory of the specified drive.
  Types: `Drive :: string(), Dir :: filename(), Reason :: posix() | badarg`.
  """.
  -spec get_cwd(Drive) -> {ok, Dir} | {error, Reason}.

  -doc """
  Lists all files in a directory, except files with raw filenames. Returns {ok, Filenames} if successful, otherwise {error, Reason}. Filenames is a list of the names of all the files in the directory. The names are not sorted.
  Types: `Dir :: name_all(), Filenames :: [filename()], Reason :: posix() | badarg | {no_translation, Filename :: unicode:latin1_binary()}`.
  """.
  -spec list_dir(Dir) -> {ok, Filenames} | {error, Reason}.

  -doc """
  Lists all the files in a directory, including files with raw filenames. Returns {ok, Filenames} if successful, otherwise {error, Reason}. Filenames is a list of the names of all the files in the directory. The names are not sorted.
  Types: `Dir :: name_all(), Filenames :: [filename_all()], Reason :: posix() | badarg`.
  """.
  -spec list_dir_all(Dir) -> {ok, Filenames} | {error, Reason}.

  -doc """
  Tries to create directory Dir. Missing parent directories are not created. Returns ok if successful.
  Types: `Dir :: name_all(), Reason :: posix() | badarg`.
  """.
  -spec make_dir(Dir) -> ok | {error, Reason}.

  -doc """
  Makes a hard link from Existing to New on platforms supporting links (Unix and Windows). This function returns ok if the link was successfully created, otherwise {error, Reason}. On platforms not supporting links, {error,enotsup} is returned.
  Types: `Existing :: name_all(), New :: name_all(), Reason :: posix() | badarg`.
  """.
  -spec make_link(Existing, New) -> ok | {error, Reason}.

  -doc """
  Creates a symbolic link New to the file or directory Existing on platforms supporting symbolic links (most Unix systems and Windows, beginning with Vista). Existing does not need to exist. Returns ok if the link is successfully created, otherwise {error, Reason}. On platforms not supporting symbolic links, {error, enotsup} is returned.
  Types: `Existing :: name_all(), New :: name_all(), Reason :: posix() | badarg`.
  """.
  -spec make_symlink(Existing, New) -> ok | {error, Reason}.

  -doc """
  Returns the filename encoding mode. If it is latin1, the system translates no filenames. If it is utf8, filenames are converted back and forth to the native filename encoding (usually UTF-8, but UTF-16 on Windows).
  """.
  -spec native_name_encoding() -> latin1 | utf8.

  -doc """
  Opens file File in the mode determined by Modes, which can contain one or more of the following options:
  Types: `File :: Filename | iodata(), Filename :: name_all(), Modes :: [mode() | ram | directory], IoDevice :: io_device(), Reason :: posix() | badarg | system_limit`.
  """.
  -spec open(File, Modes) -> {ok, IoDevice} | {error, Reason}.

  -doc """
  Searches the path Path (a list of directory names) until the file Filename is found. If Filename is an absolute filename, Path is ignored. Then reads Erlang terms, separated by ., from the file.
  Types: `Path :: [Dir], Dir :: name_all(), Filename :: name_all(), Terms :: [term()], FullName :: filename_all(), Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec path_consult(Path, Filename) -> {ok, Terms, FullName} | {error, Reason}.

  -doc """
  Searches the path Path (a list of directory names) until the file Filename is found. If Filename is an absolute filename, Path is ignored. Then reads and evaluates Erlang expressions, separated by . (or ,, a sequence of expressions is also an expression), from the file. The result of evaluation is not returned; any expression sequence in the file must be there for its side effect.
  Types: `Path :: [Dir :: name_all()], Filename :: name_all(), FullName :: filename_all(), Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec path_eval(Path, Filename) -> {ok, FullName} | {error, Reason}.

  -doc """
  Searches the path Path (a list of directory names) until the file Filename is found. If Filename is an absolute filename, Path is ignored. Then opens the file in the mode determined by Modes.
  Types: `Path :: [Dir :: name_all()], Filename :: name_all(), Modes :: [mode() | directory], IoDevice :: io_device(), FullName :: filename_all(), Reason :: posix() | badarg | system_limit`.
  """.
  -spec path_open(Path, Filename, Modes) -> {ok, IoDevice, FullName} | {error, Reason}.

  -doc """
  Searches the path Path (a list of directory names) until the file Filename is found. If Filename is an absolute filename, Path is ignored. Then reads and evaluates Erlang expressions, separated by . (or ,, a sequence of expressions is also an expression), from the file.
  Types: `Path :: [Dir :: name_all()], Filename :: name_all(), Value :: term(), FullName :: filename_all(), Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec path_script(Path, Filename) -> {ok, Value, FullName} | {error, Reason}.

  -doc """
  The same as path_script/2 but the variable bindings Bindings are used in the evaluation. See erl_eval about variable bindings.
  Types: `Path :: [Dir :: name_all()], Filename :: name_all(), Bindings :: erl_eval:binding_struct(), Value :: term(), FullName :: filename_all(), Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec path_script(Path, Filename, Bindings) -> {ok, Value, FullName} | {error, Reason}.

  -doc """
  Sets the position of the file referenced by IoDevice to Location. Returns {ok, NewPosition} (as absolute offset) if successful, otherwise {error, Reason}. Location is one of the following:
  Types: `IoDevice :: io_device(), Location :: location(), NewPosition :: integer(), Reason :: posix() | badarg | terminated`.
  """.
  -spec position(IoDevice, Location) -> {ok, NewPosition} | {error, Reason}.

  -doc """
  Performs a sequence of pread/3 in one operation, which is more efficient than calling them one at a time. Returns {ok, [Data, ...]} or {error, Reason}, where each Data, the result of the corresponding pread, is either a list or a binary depending on the mode of the file, or eof if the requested position is beyond end of file.
  Types: `IoDevice :: io_device(), LocNums :: [{Location :: location(), Number :: non_neg_integer()}], DataL :: [Data], Data :: string() | binary() | eof, Reason :: posix() | badarg | terminated`.
  """.
  -spec pread(IoDevice, LocNums) -> {ok, DataL} | eof | {error, Reason}.

  -doc """
  Combines position/2 and read/2 in one operation, which is more efficient than calling them one at a time.
  Types: `IoDevice :: io_device(), Location :: location(), Number :: non_neg_integer(), Data :: string() | binary(), Reason :: posix() | badarg | terminated`.
  """.
  -spec pread(IoDevice, Location, Number) -> {ok, Data} | eof | {error, Reason}.

  -doc """
  Performs a sequence of pwrite/3 in one operation, which is more efficient than calling them one at a time. Returns ok or {error, {N, Reason}}, where N is the number of successful writes done before the failure.
  Types: `IoDevice :: io_device(), LocBytes :: [{Location :: location(), Bytes :: iodata()}], N :: non_neg_integer(), Reason :: posix() | badarg | terminated`.
  """.
  -spec pwrite(IoDevice, LocBytes) -> ok | {error, {N, Reason}}.

  -doc """
  Combines position/2 and write/2 in one operation, which is more efficient than calling them one at a time.
  Types: `IoDevice :: io_device(), Location :: location(), Bytes :: iodata(), Reason :: posix() | badarg | terminated`.
  """.
  -spec pwrite(IoDevice, Location, Bytes) -> ok | {error, Reason}.

  -doc """
  Reads Number bytes/characters from the file referenced by IoDevice.
  Types: `IoDevice :: io_device() | io:device(), Number :: non_neg_integer(), Data :: string() | binary(), Reason :: posix() | badarg | terminated | {no_translation, unicode, latin1}`.
  """.
  -spec read(IoDevice, Number) -> {ok, Data} | eof | {error, Reason}.

  -doc """
  Equivalent to read_file(Filename, []).
  Types: `Filename :: name_all(), Binary :: binary(), Reason :: posix() | badarg | terminated | system_limit`.
  """.
  -spec read_file(Filename) -> {ok, Binary} | {error, Reason}.

  -doc """
  Returns {ok, Binary}, where Binary is a binary data object that contains the contents of Filename, or {error, Reason} if an error occurs.
  Types: `Filename :: name_all(), Opts :: [read_file_option()], Binary :: binary(), Reason :: posix() | badarg | terminated | system_limit`.
  """.
  -spec read_file(Filename, Opts) -> {ok, Binary} | {error, Reason}.

  -doc """
  Equivalent to read_file_info(File, []).
  Types: `File :: name_all() | io_device(), FileInfo :: file_info(), Reason :: posix() | badarg`.
  """.
  -spec read_file_info(File) -> {ok, FileInfo} | {error, Reason}.

  -doc """
  Retrieves information about a file. Returns {ok, FileInfo} if successful, otherwise {error, Reason}.
  Types: `File :: name_all() | io_device(), Opts :: [file_info_option()], FileInfo :: file_info(), Reason :: posix() | badarg`.
  """.
  -spec read_file_info(File, Opts) -> {ok, FileInfo} | {error, Reason}.

  -doc """
  Reads a line of bytes/characters from the file referenced by IoDevice.
  Types: `IoDevice :: io_device() | io:device(), Data :: string() | binary(), Reason :: posix() | badarg | terminated | {no_translation, unicode, latin1}`.
  """.
  -spec read_line(IoDevice) -> {ok, Data} | eof | {error, Reason}.

  -doc """
  Returns {ok, Filename} if Name refers to a symbolic link that is not a raw filename, or {error, Reason} otherwise. On platforms that do not support symbolic links, the return value is {error,enotsup}.
  Types: `Name :: name_all(), Filename :: filename(), Reason :: posix() | badarg`.
  """.
  -spec read_link(Name) -> {ok, Filename} | {error, Reason}.

  -doc """
  Returns {ok, Filename} if Name refers to a symbolic link or {error, Reason} otherwise. On platforms that do not support symbolic links, the return value is {error, enotsup}.
  Types: `Name :: name_all(), Filename :: filename_all(), Reason :: posix() | badarg`.
  """.
  -spec read_link_all(Name) -> {ok, Filename} | {error, Reason}.

  -doc """
  Equivalent to read_link_info(Name, []).
  Types: `Name :: name_all(), FileInfo :: file_info(), Reason :: posix() | badarg`.
  """.
  -spec read_link_info(Name) -> {ok, FileInfo} | {error, Reason}.

  -doc """
  Works like read_file_info/1,2 except that if Name is a symbolic link, information about the link is returned in the file_info record and the type field of the record is set to symlink.
  Types: `Name :: name_all(), Opts :: [file_info_option()], FileInfo :: file_info(), Reason :: posix() | badarg`.
  """.
  -spec read_link_info(Name, Opts) -> {ok, FileInfo} | {error, Reason}.

  -doc """
  Tries to rename the file Source to Destination. It can be used to move files (and directories) between directories, but it is not sufficient to specify the destination only. The destination filename must also be specified. For example, if bar is a normal file and foo and baz are directories, rename("foo/bar", "baz") returns an error, but rename("foo/bar", "baz/bar") succeeds. Returns ok if it is successful.
  Types: `Source :: name_all(), Destination :: name_all(), Reason :: posix() | badarg`.
  """.
  -spec rename(Source, Destination) -> ok | {error, Reason}.

  -doc """
  Reads and evaluates Erlang expressions, separated by . (or ,, a sequence of expressions is also an expression), from the file.
  Types: `Filename :: name_all(), Value :: term(), Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec script(Filename) -> {ok, Value} | {error, Reason}.

  -doc """
  The same as script/1 but the variable bindings Bindings are used in the evaluation. See erl_eval about variable bindings.
  Types: `Filename :: name_all(), Bindings :: erl_eval:binding_struct(), Value :: term(), Reason :: posix() | badarg | terminated | system_limit | {Line :: integer(), Mod :: module(), Term :: term()}`.
  """.
  -spec script(Filename, Bindings) -> {ok, Value} | {error, Reason}.

  -doc """
  Sends the file Filename to Socket. Returns {ok, BytesSent} if successful, otherwise {error, Reason}.
  Types: `Filename :: name_all(), Socket :: inet:socket() | socket:socket() | fun((iolist()) -> ok | {error, inet:posix() | closed})`.
  """.
  -spec sendfile(Filename, Socket) -> {ok, non_neg_integer()} | {error, inet:posix() | closed | badarg | not_owner}.

  -doc """
  Sends Bytes from the file referenced by RawFile beginning at Offset to Socket. Returns {ok, BytesSent} if successful, otherwise {error, Reason}. If Bytes is set to 0 all data after the specified Offset is sent.
  Types: `RawFile :: fd(), Socket :: inet:socket() | socket:socket() | fun((iolist()) -> ok | {error, inet:posix() | closed}), Offset :: non_neg_integer(), Bytes :: non_neg_integer(), Opts :: [sendfile_option()]`.
  """.
  -spec sendfile(RawFile, Socket, Offset, Bytes, Opts) -> {ok, non_neg_integer()} | {error, inet:posix() | closed | badarg | not_owner}.

  -doc """
  Sets the current working directory of the file server to Dir. Returns ok if successful.
  Types: `Dir :: name() | EncodedBinary, EncodedBinary :: binary(), Reason :: posix() | badarg | no_translation`.
  """.
  -spec set_cwd(Dir) -> ok | {error, Reason}.

  -doc """
  Ensures that any buffers kept by the operating system (not by the Erlang runtime system) are written to disk. On some platforms, this function might have no effect.
  Types: `IoDevice :: io_device(), Reason :: posix() | badarg | terminated`.
  """.
  -spec sync(IoDevice) -> ok | {error, Reason}.

  -doc """
  Truncates the file referenced by IoDevice at the current position. Returns ok if successful, otherwise {error, Reason}.
  Types: `IoDevice :: io_device(), Reason :: posix() | badarg | terminated`.
  """.
  -spec truncate(IoDevice) -> ok | {error, Reason}.

  -doc """
  Writes Bytes to the file referenced by IoDevice. This function is the only way to write to a file opened in raw mode (although it works for normally opened files too). Returns ok if successful, and {error, Reason} otherwise.
  Types: `IoDevice :: io_device() | io:device(), Bytes :: iodata(), Reason :: posix() | badarg | terminated`.
  """.
  -spec write(IoDevice, Bytes) -> ok | {error, Reason}.

  -doc """
  Writes the contents of the iodata term Bytes to file Filename. The file is created if it does not exist. If it exists, the previous contents are overwritten. Returns ok if successful, otherwise {error, Reason}.
  Types: `Filename :: name_all(), Bytes :: iodata(), Reason :: posix() | badarg | terminated | system_limit`.
  """.
  -spec write_file(Filename, Bytes) -> ok | {error, Reason}.

  -doc """
  Same as write_file/2, but takes a third argument Modes, a list of possible modes, see open/2. The mode flags binary and write are implicit, so they are not to be used.
  Types: `Filename :: name_all(), Bytes :: iodata(), Modes :: [mode()], Reason :: posix() | badarg | terminated | system_limit`.
  """.
  -spec write_file(Filename, Bytes, Modes) -> ok | {error, Reason}.

  -doc """
  Equivalent to write_file_info(Filename, FileInfo, []).
  Types: `Filename :: name_all(), FileInfo :: file_info(), Reason :: posix() | badarg`.
  """.
  -spec write_file_info(Filename, FileInfo) -> ok | {error, Reason}.

  -doc """
  Changes file information. Returns ok if successful, otherwise {error, Reason}.
  Types: `Filename :: name_all(), Opts :: [file_info_option()], FileInfo :: file_info(), Reason :: posix() | badarg`.
  """.
  -spec write_file_info(Filename, FileInfo, Opts) -> ok | {error, Reason}.
