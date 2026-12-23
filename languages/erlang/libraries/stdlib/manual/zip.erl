-doc """
Erlang/OTP stdlib module. Call its exports as `zip:Function(Args)`.
""".
-module(zip).

  -doc """
  Equivalent to zip(Name, FileList).
  Types: `Name :: file:name(), FileList :: [FileSpec], FileSpec :: file:name() | {file:name(), binary()} | {file:name(), binary(), file:file_info()}, RetValue :: {ok, FileName :: filename()} | {ok, {FileName :: filename(), binary()}} | {error, Reason :: term()}`.
  """.
  -spec create(Name, FileList) -> RetValue.

  -doc """
  Equivalent to zip(Name, FileList, Options).
  Types: `Name :: file:name(), FileList :: [FileSpec], FileSpec :: file:name() | {file:name(), binary()} | {file:name(), binary(), file:file_info()}, Options :: [Option], Option :: create_option(), RetValue :: {ok, FileName :: filename()} | {ok, {FileName :: filename(), binary()}} | {error, Reason :: term()}`.
  """.
  -spec create(Name, FileList, Options) -> RetValue.

  -doc """
  Equivalent to unzip(Archive).
  Types: `Archive :: file:name() | binary(), RetValue :: {ok, FileList} | {ok, FileBinList} | {error, Reason :: term()} | {error, {Name :: file:name(), Reason :: term()}}, FileList :: [file:name()], FileBinList :: [{file:name(), binary()}]`.
  """.
  -spec extract(Archive) -> RetValue.

  -doc """
  Equivalent to unzip(Archive, Options).
  Types: `Archive :: file:name() | binary(), Options :: [Option], Option :: {file_list, FileList} | keep_old_files | verbose | memory | {file_filter, FileFilter} | {cwd, CWD}, FileList :: [file:name()], FileBinList :: [{file:name(), binary()}], FileFilter :: fun((ZipFile) -> boolean()), CWD :: file:filename(), ZipFile :: zip_file(), RetValue :: {ok, FileList} | {ok, FileBinList} | {error, Reason :: term()} | {error, {Name :: file:name(), Reason :: term()}}`.
  """.
  -spec extract(Archive, Options) -> RetValue.

  -doc """
  Calls Fun(FileInArchive, GetInfo, GetBin, AccIn) on successive files in the Archive, starting with AccIn == Acc0.
  Types: `Fun :: fun((FileInArchive, GetInfo, GetBin, AccIn) -> AccOut), FileInArchive :: file:name(), GetInfo :: fun(() -> file:file_info()), GetBin :: fun(() -> binary()), Acc0 :: term(), Acc1 :: term(), AccIn :: term(), AccOut :: term(), Archive :: file:name() | {file:name(), binary()}, Reason :: term()`.
  """.
  -spec foldl(Fun, Acc0, Archive) -> {ok, Acc1} | {error, Reason}.

  -doc """
  Equivalent to list_dir(Archive, []).
  Types: `Archive :: file:name() | binary(), RetValue :: {ok, CommentAndFiles} | {error, Reason :: term()}, CommentAndFiles :: [zip_comment() | zip_file()]`.
  """.
  -spec list_dir(Archive) -> RetValue.

  -doc """
  Retrieves all filenames in the zip archive Archive.
  Types: `Archive :: file:name() | binary(), RetValue :: {ok, CommentAndFiles} | {error, Reason :: term()}, CommentAndFiles :: [zip_comment() | zip_file()], Options :: [Option], Option :: cooked | skip_directories | {extra, extra()}`.
  """.
  -spec list_dir(Archive, Options) -> RetValue.

  -doc """
  Prints all filenames in the zip archive Archive to the Erlang shell. (Similar to tar t.)
  Types: `Archive :: file:name() | binary() | ZipHandle, ZipHandle :: handle()`.
  """.
  -spec t(Archive) -> ok.

  -doc """
  Equivalent to list_dir(Archive, []).
  Types: `Archive :: file:name() | binary(), RetValue :: {ok, CommentAndFiles} | {error, Reason :: term()}, CommentAndFiles :: [zip_comment() | zip_file()]`.
  """.
  -spec table(Archive) -> RetValue.

  -doc """
  Equivalent to list_dir(Archive, Options).
  Types: `Archive :: file:name() | binary(), RetValue :: {ok, CommentAndFiles} | {error, Reason :: term()}, CommentAndFiles :: [zip_comment() | zip_file()], Options :: [Option], Option :: cooked`.
  """.
  -spec table(Archive, Options) -> RetValue.

  -doc """
  Prints filenames and information about all files in the zip archive Archive to the Erlang shell. (Similar to tar tv.)
  Types: `Archive :: file:name() | binary() | ZipHandle, ZipHandle :: handle()`.
  """.
  -spec tt(Archive) -> ok.

  -doc """
  Equivalent to unzip(Archive, []).
  Types: `Archive :: file:name() | binary(), RetValue :: {ok, FileList} | {ok, FileBinList} | {error, Reason :: term()} | {error, {Name :: file:name(), Reason :: term()}}, FileList :: [file:name()], FileBinList :: [{file:name(), binary()}]`.
  """.
  -spec unzip(Archive) -> RetValue.

  -doc """
  Extracts all files from a zip archive.
  Types: `Archive :: file:name() | binary(), Options :: [Option], Option :: {file_list, FileList} | cooked | keep_old_files | verbose | memory | skip_directories | {file_filter, FileFilter} | {cwd, CWD} | {extra, extra()}, FileList :: [file:name()], FileBinList :: [{file:name(), binary()}], FileFilter :: fun((ZipFile) -> boolean()), CWD :: file:filename(), ZipFile :: zip_file(), RetValue :: {ok, FileList} | {ok, FileBinList} | {error, Reason :: term()} | {error, {Name :: file:name(), Reason :: term()}}`.
  """.
  -spec unzip(Archive, Options) -> RetValue.

  -doc """
  Equivalent to zip(Name, FileList, []).
  Types: `Name :: file:name(), FileList :: [FileSpec], FileSpec :: file:name() | {file:name(), binary()} | {file:name(), binary(), file:file_info()}, RetValue :: {ok, FileName :: file:name()} | {ok, {FileName :: file:name(), binary()}} | {error, Reason :: term()}`.
  """.
  -spec zip(Name, FileList) -> RetValue.

  -doc """
  Creates a zip archive containing the files specified in FileList.
  Types: `Name :: file:name(), FileList :: [FileSpec], FileSpec :: file:name() | {file:name(), binary()} | {file:name(), binary(), file:file_info()}, Options :: [Option], Option :: create_option(), RetValue :: {ok, FileName :: file:name()} | {ok, {FileName :: file:name(), binary()}} | {error, Reason :: term()}`.
  """.
  -spec zip(Name, FileList, Options) -> RetValue.

  -doc """
  Closes a zip archive, previously opened with zip_open/1,2. All resources are closed, and the handle is not to be used after closing.
  Types: `ZipHandle :: handle()`.
  """.
  -spec zip_close(ZipHandle) -> ok | {error, einval}.

  -doc """
  Equivalent to zip_get/2.
  Types: `ZipHandle :: handle(), Result :: file:name() | {file:name(), binary()}, Reason :: term()`.
  """.
  -spec zip_get(ZipHandle) -> {ok, [Result]} | {error, Reason}.

  -doc """
  Extracts one or all files from an open archive.
  Types: `FileName :: file:name(), ZipHandle :: handle(), Result :: file:name() | {file:name(), binary()}, Reason :: term()`.
  """.
  -spec zip_get(FileName, ZipHandle) -> {ok, Result} | {error, Reason}.

  -doc """
  Extracts one crc32 checksum from an open archive.
  Types: `FileName :: file:name(), ZipHandle :: handle(), CRC :: non_neg_integer(), Reason :: term()`.
  """.
  -spec zip_get_crc32(FileName, ZipHandle) -> {ok, CRC} | {error, Reason}.

  -doc """
  Returns the file list of an open zip archive. The first returned element is the zip archive comment.
  Types: `Result :: [zip_comment() | zip_file()], ZipHandle :: handle(), Reason :: term()`.
  """.
  -spec zip_list_dir(ZipHandle) -> {ok, Result} | {error, Reason}.

  -doc """
  Equivalent to zip_open/2.
  Types: `Archive :: file:name() | binary(), ZipHandle :: handle(), Reason :: term()`.
  """.
  -spec zip_open(Archive) -> {ok, ZipHandle} | {error, Reason}.

  -doc """
  Opens a zip archive, and reads and saves its directory. This means that later reading files from the archive is faster than unzipping files one at a time with unzip/1,2.
  Types: `Archive :: file:name() | binary(), ZipHandle :: handle(), Options :: [Option], Option :: cooked | memory | {cwd, CWD :: file:filename()} | {extra, extra()}, Reason :: term()`.
  """.
  -spec zip_open(Archive, Options) -> {ok, ZipHandle} | {error, Reason}.
