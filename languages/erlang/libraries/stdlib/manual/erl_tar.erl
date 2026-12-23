-doc """
Erlang/OTP stdlib module. Call its exports as `erl_tar:Function(Args)`.
""".
-module(erl_tar).

  -doc """
  Equivalent to add/4.
  Types: `TarDescriptor :: tar_descriptor(), Name :: name_in_archive() | {name_in_archive(), file:filename_all()}, Options :: [add_opt()]`.
  """.
  -spec add(TarDescriptor, Name, Options) -> ok | {error, term()}.

  -doc """
  Adds a file to a tar file that has been opened for writing by open/1.
  Types: `TarDescriptor :: tar_descriptor(), Filename :: file:filename_all(), NameInArchive :: name_in_archive(), Options :: [add_opt()]`.
  """.
  -spec add(TarDescriptor, Filename, NameInArchive, Options) -> ok | {error, term()}.

  -doc """
  Closes a tar file opened by open/2.
  """.
  -spec close(TarDescriptor :: tar_descriptor()) -> ok | {error, term()}.

  -doc """
  Creates a tar file and archives the files whose names are specified in FileList into it. The files can either be read from disk or be specified as binaries.
  """.
  -spec create(file:filename_all(), filelist()) -> ok | {error, {string(), term()}}.

  -doc """
  Creates a tar file and archives the files whose names are specified in FileList into it. The files can either be read from disk or be specified as binaries.
  """.
  -spec create(file:filename_all(), filelist(), [create_opt()]) -> ok | {error, term()} | {error, {string(), term()}}.

  -doc """
  Extracts all files from a tar archive.
  """.
  -spec extract(Open :: open_type()) -> ok | {error, term()}.

  -doc """
  Extracts files from a tar archive.
  """.
  -spec extract(Open :: open_type(), []) -> ok | {error, term()}; (Open :: open_type(), [extract_opt(), ...]) -> ok | {ok, [{string(), binary()}]} | {error, term()}.

  -doc """
  Converts an error reason term to a human-readable error message string.
  """.
  -spec format_error(term()) -> string().

  -doc """
  The Fun is the definition of what to do when the different storage operations functions are to be called from the higher tar handling functions (such as add/3, add/4, and close/1).
  """.
  -spec init(UserData :: user_data(), write | read, file_op()) -> {ok, tar_descriptor()} | {error, badarg}.

  -doc """
  Creates a tar file for writing (any existing file with the same name is truncated).
  """.
  -spec open(Open :: open_type(), [write | compressed | cooked]) -> {ok, tar_descriptor()} | {error, term()}.

  -doc """
  Prints the names of all files in the tar file Name to the Erlang shell (similar to "tar t").
  """.
  -spec t(file:filename()) -> ok | {error, term()}.

  -doc """
  Equivalent to table(Open, []).
  """.
  -spec table(Open :: open_type() | tar_descriptor()) -> {ok, [name_in_archive()]} | {error, term()}.

  -doc """
  Retrieves the names of all files in the tar file Name.
  """.
  -spec table(Open :: open_type() | tar_descriptor(), [compressed | verbose | cooked]) -> {ok, [name_in_archive() | tar_entry()]} | {error, term()}.

  -doc """
  Prints names and information about all files in the tar file Name to the Erlang shell (similar to "tar tv").
  """.
  -spec tt(open_type()) -> ok | {error, term()}.
