-doc """
Erlang/OTP tools module. Call its exports as `tags:Function(Args)`.
""".
-module(tags).

  -doc """
  Equivalent to dir(Dir, []).
  Types: `Dir :: file:filename()`.
  """.
  -spec dir(Dir) -> ok | error.

  -doc """
  Create a TAGS file for all files in directory Dir.
  Types: `Dir :: file:filename(), Options :: [option()]`.
  """.
  -spec dir(Dir, Options) -> ok | error.

  -doc """
  Equivalent to dirs(Dirs, []).
  Types: `DirList :: [file:filename()]`.
  """.
  -spec dirs(DirList) -> ok | error.

  -doc """
  Create a TAGS file for all files in any directory in DirList.
  Types: `DirList :: [file:filename()], Options :: [option()]`.
  """.
  -spec dirs(DirList, Options) -> ok | error.

  -doc """
  Equivalent to file(Name, []).
  Types: `File :: file:filename()`.
  """.
  -spec file(File) -> ok | error.

  -doc """
  Create a TAGS file for the file File.
  Types: `File :: file:filename(), Options :: [option()]`.
  """.
  -spec file(File, Options) -> ok | error.

  -doc """
  Equivalent to files(Files, []).
  Types: `FileList :: [file:filename()]`.
  """.
  -spec files(FileList) -> ok | error.

  -doc """
  Create a TAGS file for the files in the list FileList.
  Types: `FileList :: [file:filename()], Options :: [option()]`.
  """.
  -spec files(FileList, Options) -> ok | error.

  -doc """
  Equivalent to root([]).
  """.
  -spec root() -> ok | error.

  -doc """
  Create a TAGS file covering all files in the Erlang distribution.
  Types: `Options :: [option()]`.
  """.
  -spec root(Options) -> ok | error.

  -doc """
  Equivalent to subdir(Dir, []).
  Types: `Dir :: file:filename()`.
  """.
  -spec subdir(Dir) -> ok | error.

  -doc """
  Descend recursively into the directory Dir and create a TAGS file based on all files found.
  Types: `Dir :: file:filename(), Options :: [option()]`.
  """.
  -spec subdir(Dir, Options) -> ok | error.

  -doc """
  Equivalent to subdirs(Dirs, []).
  Types: `DirList :: [file:filename()]`.
  """.
  -spec subdirs(DirList) -> ok | error.

  -doc """
  Descend recursively into the directories in DirList and create a TAGS file based on all files found.
  Types: `DirList :: [file:filename()], Options :: [option()]`.
  """.
  -spec subdirs(DirList, Options) -> ok | error.
