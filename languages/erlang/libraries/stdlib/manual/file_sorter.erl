-doc """
Erlang/OTP stdlib module. Call its exports as `file_sorter:Function(Args)`.
""".
-module(file_sorter).

  -doc """
  Equivalent to check([FileName], []).
  Types: `FileName :: file_name(), Reply :: {ok, [Result]} | {error, reason()}, Result :: {FileName, TermPosition, term()}, TermPosition :: pos_integer()`.
  """.
  -spec check(FileName) -> Reply.

  -doc """
  Checks files for sortedness. If a file is not sorted, the first out-of-order element is returned. The first term on a file has position 1.
  Types: `FileNames :: file_names(), Options :: options(), Reply :: {ok, [Result]} | {error, reason()}, Result :: {FileName, TermPosition, term()}, FileName :: file_name(), TermPosition :: pos_integer()`.
  """.
  -spec check(FileNames, Options) -> Reply.

  -doc """
  Equivalent to keycheck(KeyPos, [Filename], []).
  Types: `KeyPos :: key_pos(), FileName :: file_name(), Reply :: {ok, [Result]} | {error, reason()}, Result :: {FileName, TermPosition, term()}, TermPosition :: pos_integer()`.
  """.
  -spec keycheck(KeyPos, FileName) -> Reply.

  -doc """
  Checks files for sortedness. If a file is not sorted, the first out-of-order element is returned. The first term on a file has position 1.
  Types: `KeyPos :: key_pos(), FileNames :: file_names(), Options :: options(), Reply :: {ok, [Result]} | {error, reason()}, Result :: {FileName, TermPosition, term()}, FileName :: file_name(), TermPosition :: pos_integer()`.
  """.
  -spec keycheck(KeyPos, FileNames, Options) -> Reply.

  -doc """
  Equivalent to keymerge(KeyPos, FileNames, Output, []).
  Types: `KeyPos :: key_pos(), FileNames :: file_names(), Output :: output(), Reply :: ok | {error, reason()} | output_reply()`.
  """.
  -spec keymerge(KeyPos, FileNames, Output) -> Reply.

  -doc """
  Merges tuples on files. Each input file is assumed to be sorted on key(s).
  Types: `KeyPos :: key_pos(), FileNames :: file_names(), Output :: output(), Options :: options(), Reply :: ok | {error, reason()} | output_reply()`.
  """.
  -spec keymerge(KeyPos, FileNames, Output, Options) -> Reply.

  -doc """
  Sorts tuples on files.
  Types: `KeyPos :: key_pos(), FileName :: file_name(), Reply :: ok | {error, reason()} | input_reply() | output_reply()`.
  """.
  -spec keysort(KeyPos, FileName) -> Reply.

  -doc """
  Equivalent to keysort(KeyPos, Input, Output, []).
  Types: `KeyPos :: key_pos(), Input :: input(), Output :: output(), Reply :: ok | {error, reason()} | input_reply() | output_reply()`.
  """.
  -spec keysort(KeyPos, Input, Output) -> Reply.

  -doc """
  Sorts tuples on files. The sort is performed on the element(s) mentioned in KeyPos. If two tuples compare equal (==) on one element, the next element according to KeyPos is compared. The sort is stable.
  Types: `KeyPos :: key_pos(), Input :: input(), Output :: output(), Options :: options(), Reply :: ok | {error, reason()} | input_reply() | output_reply()`.
  """.
  -spec keysort(KeyPos, Input, Output, Options) -> Reply.

  -doc """
  Equivalent to merge(FileNames, Output, []).
  Types: `FileNames :: file_names(), Output :: output(), Reply :: ok | {error, reason()} | output_reply()`.
  """.
  -spec merge(FileNames, Output) -> Reply.

  -doc """
  Merges terms on files. Each input file is assumed to be sorted.
  Types: `FileNames :: file_names(), Output :: output(), Options :: options(), Reply :: ok | {error, reason()} | output_reply()`.
  """.
  -spec merge(FileNames, Output, Options) -> Reply.

  -doc """
  Sorts terms on files.
  Types: `FileName :: file_name(), Reply :: ok | {error, reason()} | input_reply() | output_reply()`.
  """.
  -spec sort(FileName) -> Reply.

  -doc """
  Equivalent to sort(Input, Output, []).
  Types: `Input :: input(), Output :: output(), Reply :: ok | {error, reason()} | input_reply() | output_reply()`.
  """.
  -spec sort(Input, Output) -> Reply.

  -doc """
  Sorts terms on files.
  Types: `Input :: input(), Output :: output(), Options :: options(), Reply :: ok | {error, reason()} | input_reply() | output_reply()`.
  """.
  -spec sort(Input, Output, Options) -> Reply.
