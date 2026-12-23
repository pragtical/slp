-doc """
Erlang/OTP stdlib module. Call its exports as `erl_scan:Function(Args)`.
""".
-module(erl_scan).

  -doc """
  Returns the category of Token.
  Types: `Token :: token()`.
  """.
  -spec category(Token) -> category().

  -doc """
  Returns the column of Token's collection of annotations.
  Types: `Token :: token()`.
  """.
  -spec column(Token) -> erl_anno:column() | undefined.

  -doc """
  Returns the end location of the text of Token's collection of annotations. If there is no text, undefined is returned.
  Types: `Token :: token()`.
  """.
  -spec end_location(Token) -> erl_anno:location() | undefined.

  -doc """
  Uses an ErrorDescriptor and returns a string that describes the error or warning. This function is usually called implicitly when an ErrorInfo structure is processed (see section Error Information).
  Types: `ErrorDescriptor :: error_description()`.
  """.
  -spec format_error(ErrorDescriptor) -> string().

  -doc """
  Returns the line of Token's collection of annotations.
  Types: `Token :: token()`.
  """.
  -spec line(Token) -> erl_anno:line().

  -doc """
  Returns the location of Token's collection of annotations.
  Types: `Token :: token()`.
  """.
  -spec location(Token) -> erl_anno:location().

  -doc """
  Returns true if Atom is an Erlang reserved word, otherwise false.
  """.
  -spec reserved_word(Atom :: atom()) -> boolean().

  -doc """
  Equivalent to string(String, 1).
  Types: `String :: string(), Return :: {ok, Tokens :: tokens(), EndLocation} | {error, ErrorInfo :: error_info(), ErrorLocation}, EndLocation :: erl_anno:location(), ErrorLocation :: erl_anno:location()`.
  """.
  -spec string(String) -> Return.

  -doc """
  Equivalent to string(String, StartLocation, []).
  Types: `String :: string(), Return :: {ok, Tokens :: tokens(), EndLocation} | {error, ErrorInfo :: error_info(), ErrorLocation}, StartLocation :: erl_anno:location(), EndLocation :: erl_anno:location(), ErrorLocation :: erl_anno:location()`.
  """.
  -spec string(String, StartLocation) -> Return.

  -doc """
  Takes the list of characters String and tries to scan (tokenize) them.
  Types: `String :: string(), Options :: options(), Return :: {ok, Tokens :: tokens(), EndLocation} | {error, ErrorInfo :: error_info(), ErrorLocation}, StartLocation :: erl_anno:location(), EndLocation :: erl_anno:location(), ErrorLocation :: erl_anno:location()`.
  """.
  -spec string(String, StartLocation, Options) -> Return.

  -doc """
  Returns the symbol of Token.
  Types: `Token :: token()`.
  """.
  -spec symbol(Token) -> symbol().

  -doc """
  Returns the text of Token's collection of annotations. If there is no text, undefined is returned.
  Types: `Token :: token()`.
  """.
  -spec text(Token) -> erl_anno:text() | undefined.

  -doc """
  Equivalent to tokens(Continuation, CharSpec, StartLocation, []).
  Types: `Continuation :: return_cont() | [], CharSpec :: char_spec(), StartLocation :: erl_anno:location(), Return :: {done, Result :: tokens_result(), LeftOverChars :: char_spec()} | {more, Continuation1 :: return_cont()}`.
  """.
  -spec tokens(Continuation, CharSpec, StartLocation) -> Return.

  -doc """
  This is the re-entrant scanner, which scans characters until either a dot ('.' followed by a white space) or eof is reached.
  Types: `Continuation :: return_cont() | [], CharSpec :: char_spec(), StartLocation :: erl_anno:location(), Options :: options(), Return :: {done, Result :: tokens_result(), LeftOverChars :: char_spec()} | {more, Continuation1 :: return_cont()}`.
  """.
  -spec tokens(Continuation, CharSpec, StartLocation, Options) -> Return.
