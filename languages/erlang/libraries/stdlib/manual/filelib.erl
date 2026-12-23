-doc """
Erlang/OTP stdlib module. Call its exports as `filelib:Function(Args)`.
""".
-module(filelib).

  -doc """
  Ensures that all parent directories for the specified file or directory name Name exist, trying to create them if necessary.
  Types: `Name :: filename_all() | dirname_all(), Reason :: file:posix()`.
  """.
  -spec ensure_dir(Name) -> ok | {error, Reason}.

  -doc """
  Ensures that all parent directories for the specified path Path exist, trying to create them if necessary.
  Types: `Path :: dirname_all(), Reason :: file:posix()`.
  """.
  -spec ensure_path(Path) -> ok | {error, Reason}.

  -doc """
  Returns the size of the specified file.
  Types: `Filename :: filename_all()`.
  """.
  -spec file_size(Filename) -> non_neg_integer().

  -doc """
  Equivalent to find_file(Filename, Dir, []).
  """.
  -spec find_file(Filename :: filename(), Dir :: filename()) -> {ok, filename()} | {error, not_found}.

  -doc """
  Looks for a file of the given name by applying suffix rules to the given directory path.
  """.
  -spec find_file(filename(), filename(), [find_file_rule()]) -> {ok, filename()} | {error, not_found}.

  -doc """
  Equivalent to find_source(Base, Dir), where Dir is filename:dirname(FilePath) and Base is filename:basename(FilePath).
  """.
  -spec find_source(filename()) -> {ok, filename()} | {error, not_found}.

  -doc """
  Equivalent to find_source(Filename, Dir, []).
  """.
  -spec find_source(filename(), filename()) -> {ok, filename()} | {error, not_found}.

  -doc """
  Applies file extension specific rules to find the source file for a given object file relative to the object directory.
  """.
  -spec find_source(filename(), filename(), [find_source_rule()]) -> {ok, filename()} | {error, not_found}.

  -doc """
  Folds function Fun over all (regular) files F in directory Dir whose basename (for example, just "baz.erl" in "foo/bar/baz.erl") matches the regular expression RegExp (for a description of the allowed regular expressions, see the re module).
  Types: `Dir :: dirname(), RegExp :: string(), Recursive :: boolean(), Fun :: fun((F :: file:filename(), AccIn) -> AccOut), AccIn :: term(), AccOut :: term()`.
  """.
  -spec fold_files(Dir, RegExp, Recursive, Fun, AccIn) -> AccOut.

  -doc """
  Returns true if Name refers to a directory, otherwise false.
  Types: `Name :: filename_all() | dirname_all()`.
  """.
  -spec is_dir(Name) -> boolean().

  -doc """
  Returns true if Name refers to a file or a directory, otherwise false.
  Types: `Name :: filename_all() | dirname_all()`.
  """.
  -spec is_file(Name) -> boolean().

  -doc """
  Returns true if Name refers to a (regular) file, otherwise false.
  Types: `Name :: filename_all()`.
  """.
  -spec is_regular(Name) -> boolean().

  -doc """
  Returns the date and time the specified file or directory was last modified, or 0 if the file does not exist.
  Types: `Name :: filename_all() | dirname_all()`.
  """.
  -spec last_modified(Name) -> file:date_time() | 0.

  -doc """
  Sanitizes the relative path by eliminating ".." and "." components to protect against directory traversal attacks.
  Types: `Filename :: filename_all(), Cwd :: filename_all(), SafeFilename :: filename_all()`.
  """.
  -spec safe_relative_path(Filename, Cwd) -> unsafe | SafeFilename.

  -doc """
  Returns a list of all files that match Unix-style wildcard string Wildcard.
  Types: `Wildcard :: filename() | dirname()`.
  """.
  -spec wildcard(Wildcard) -> [file:filename()].

  -doc """
  Same as wildcard/1, except that Cwd is used instead of the working directory.
  Types: `Wildcard :: filename() | dirname(), Cwd :: dirname()`.
  """.
  -spec wildcard(Wildcard, Cwd) -> [file:filename()].
