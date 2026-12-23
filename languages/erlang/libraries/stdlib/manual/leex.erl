-doc """
Erlang/OTP parsetools module. Call its exports as `leex:Function(Args)`.
""".
-module(leex).

  -doc """
  Equivalent to file(File, []).
  Types: `FileName :: file:filename()`.
  """.
  -spec file(FileName) -> leex_ret().

  -doc """
  Generates a lexical analyzer from the definition in the input file.
  Types: `FileName :: file:filename(), Options :: Option | [Option], Option :: {dfa_graph, boolean()} | {includefile, Includefile :: file:filename()} | {report_errors, boolean()} | {report_warnings, boolean()} | {report, boolean()} | {return_errors, boolean()} | {return_warnings, boolean()} | {return, boolean()} | {scannerfile, Scannerfile :: file:filename()} | {verbose, boolean()} | {warnings_as_errors, boolean()} | {deterministic, boolean()} | {error_location, line | column} | {tab_size, pos_integer()} | dfa_graph | report_errors | report_warnings | report | return_errors | return_warnings | return | verbose | warnings_as_errors`.
  """.
  -spec file(FileName, Options) -> leex_ret().

  -doc """
  Returns a descriptive string in English of an error reason ErrorDescriptor returned by leex:file/1,2 when there is an error in a regular expression.
  Types: `ErrorDescriptor :: term()`.
  """.
  -spec format_error(ErrorDescriptor) -> io_lib:chars().

  -doc """
  Equivalent to string(String, 1).
  Types: `String :: string(), StringRet :: {ok, Tokens, EndLoc} | ErrorInfo, Tokens :: [Token], Token :: term(), ErrorInfo :: {error, error_info(), erl_anno:location()}, EndLoc :: erl_anno:location()`.
  """.
  -spec string(String) -> StringRet.

  -doc """
  Scans String and returns either all the tokens in it or an error tuple.
  Types: `String :: string(), StringRet :: {ok, Tokens, EndLoc} | ErrorInfo, Tokens :: [Token], Token :: term(), ErrorInfo :: {error, error_info(), erl_anno:location()}, StartLoc :: erl_anno:location(), EndLoc :: erl_anno:location()`.
  """.
  -spec string(String, StartLoc) -> StringRet.

  -doc """
  Equivalent to token(Cont, Chars, 1).
  Types: `Cont :: [] | Cont1, Cont1 :: tuple(), Chars :: string() | eof, RestChars :: string() | eof, TokenRet :: {ok, Token, EndLoc} | {eof, EndLoc} | ErrorInfo, ErrorInfo :: {error, error_info(), erl_anno:location()}, Token :: term(), EndLoc :: erl_anno:location()`.
  """.
  -spec token(Cont, Chars) -> {more, Cont1} | {done, TokenRet, RestChars}.

  -doc """
  This is a re-entrant call to try and scan a single token from Chars.
  Types: `Cont :: [] | Cont1, Cont1 :: tuple(), Chars :: string() | eof, RestChars :: string() | eof, TokenRet :: {ok, Token, EndLoc} | {eof, EndLoc} | ErrorInfo, ErrorInfo :: {error, error_info(), erl_anno:location()}, Token :: term(), StartLoc :: erl_anno:location(), EndLoc :: erl_anno:location()`.
  """.
  -spec token(Cont, Chars, StartLoc) -> {more, Cont1} | {done, TokenRet, RestChars}.

  -doc """
  Equivalent to tokens(Cont, Chars, 1).
  Types: `Cont :: [] | Cont1, Cont1 :: tuple(), Chars :: string() | eof, RestChars :: string() | eof, TokensRet :: {ok, Tokens, EndLoc} | {eof, EndLoc} | ErrorInfo, Tokens :: [Token], Token :: term(), ErrorInfo :: {error, error_info(), erl_anno:location()}, EndLoc :: erl_anno:location()`.
  """.
  -spec tokens(Cont, Chars) -> {more, Cont1} | {done, TokensRet, RestChars}.

  -doc """
  This is a re-entrant call to try and scan tokens from Chars.
  Types: `Cont :: [] | Cont1, Cont1 :: tuple(), Chars :: string() | eof, RestChars :: string() | eof, TokensRet :: {ok, Tokens, EndLoc} | {eof, EndLoc} | ErrorInfo, Tokens :: [Token], Token :: term(), ErrorInfo :: {error, error_info(), erl_anno:location()}, StartLoc :: erl_anno:location(), EndLoc :: erl_anno:location()`.
  """.
  -spec tokens(Cont, Chars, StartLoc) -> {more, Cont1} | {done, TokensRet, RestChars}.
