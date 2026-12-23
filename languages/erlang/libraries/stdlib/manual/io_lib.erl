-doc """
Erlang/OTP stdlib module. Call its exports as `io_lib:Function(Args)`.
""".
-module(io_lib).

  -doc """
  Equivalent to bfwrite(Format, Data, []).
  Types: `Format :: io:format(), Data :: [term()]`.
  """.
  -spec bformat(Format, Data) -> unicode:unicode_binary().

  -doc """
  Equivalent to bfwrite(Format, Data, Options).
  Types: `Format :: io:format(), Data :: [term()], Options :: format_options()`.
  """.
  -spec bformat(Format, Data, Options) -> unicode:unicode_binary().

  -doc """
  Equivalent to bfwrite(Format, Data, []).
  Types: `Format :: io:format(), Data :: [term()]`.
  """.
  -spec bfwrite(Format, Data) -> unicode:unicode_binary().

  -doc """
  Binary variant of fwrite/3
  Types: `Format :: io:format(), Data :: [term()], Options :: format_options()`.
  """.
  -spec bfwrite(Format, Data, Options) -> unicode:unicode_binary().

  -doc """
  Equivalent to bprint(Term, #{}).
  Types: `Term :: term()`.
  """.
  -spec bprint(Term) -> unicode:unicode_binary().

  -doc """
  Returns a UTF-8 encoded binary that represents Term.
  Types: `Term :: term(), Options :: print_options()`.
  """.
  -spec bprint(Term, Options) -> unicode:unicode_binary().

  -doc """
  For details, see scan_format/2.
  Types: `FormatList :: [char() | format_spec()]`.
  """.
  -spec build_text(FormatList) -> chars().

  -doc """
  Behaves as write/2 but returns a UTF-8 encoded binary string.
  Types: `Term :: term(), Options :: [Option], Option :: {chars_limit, CharsLimit} | {depth, Depth} | {encoding, latin1 | utf8 | unicode} | {maps_order, maps:iterator_order()}, CharsLimit :: chars_limit(), Depth :: depth()`.
  """.
  -spec bwrite(Term, Options) -> unicode:unicode_binary().

  -doc """
  Returns the UTF-8 encoded binary String surrounded by Qoute.
  Types: `String :: string() | binary(), Qoute :: integer() | [], InEnc :: unicode | latin1`.
  """.
  -spec bwrite_string(String, Qoute, InEnc) -> unicode:unicode_binary().

  -doc """
  Returns true if Term is a flat list of characters in the Unicode range, otherwise false.
  Types: `Term :: term()`.
  """.
  -spec char_list(Term) -> boolean().

  -doc """
  Returns true if Term is a, possibly deep, list of characters in the Unicode range, otherwise false.
  Types: `Term :: term()`.
  """.
  -spec deep_char_list(Term) -> boolean().

  -doc """
  Returns true if Term is a, possibly deep, list of characters in the ISO Latin-1 range, otherwise false.
  Types: `Term :: term()`.
  """.
  -spec deep_latin1_char_list(Term) -> boolean().

  -doc """
  Equivalent to fwrite(Format, Data).
  Types: `Format :: io:format(), Data :: [term()]`.
  """.
  -spec format(Format, Data) -> chars().

  -doc """
  Equivalent to fwrite(Format, Data, Options).
  Types: `Format :: io:format(), Data :: [term()], Options :: format_options()`.
  """.
  -spec format(Format, Data, Options) -> chars().

  -doc """
  Tries to read String in accordance with the control sequences in Format.
  Types: `Format :: string(), String :: string(), Result :: {ok, InputList :: [fread_item()], LeftOverChars :: string()} | {more, RestFormat :: string(), Nchars :: non_neg_integer(), InputStack :: chars()} | {error, {fread, What :: fread_error()}}`.
  """.
  -spec fread(Format, String) -> Result.

  -doc """
  This is the re-entrant formatted reader. The continuation of the first call to the functions must be [].
  Types: `Continuation :: continuation() | [], CharSpec :: string() | eof, Format :: string(), Return :: {more, Continuation1 :: continuation()} | {done, Result, LeftOverChars :: string()}, Result :: {ok, InputList :: [fread_item()]} | eof | {error, {fread, What :: fread_error()}}`.
  """.
  -spec fread(Continuation, CharSpec, Format) -> Return.

  -doc """
  Returns a character list that represents Data formatted in accordance with Format.
  Types: `Format :: io:format(), Data :: [term()]`.
  """.
  -spec fwrite(Format, Data) -> chars().

  -doc """
  Returns a character list that represents Data formatted in accordance with Format in the same way as fwrite/2 and format/2, but takes an extra argument, a list of options.
  Types: `Format :: io:format(), Data :: [term()], Options :: format_options()`.
  """.
  -spec fwrite(Format, Data, Options) -> chars().

  -doc """
  Returns the indentation if String has been printed, starting at StartIndent.
  Types: `String :: string(), StartIndent :: integer()`.
  """.
  -spec indentation(String, StartIndent) -> integer().

  -doc """
  Returns true if Term is a flat list of characters in the ISO Latin-1 range, otherwise false.
  Types: `Term :: term()`.
  """.
  -spec latin1_char_list(Term) -> boolean().

  -doc """
  Returns a character list that represents a new line character.
  """.
  -spec nl() -> string().

  -doc """
  Equivalent to print(Term, 1, 80, -1).
  Types: `Term :: term()`.
  """.
  -spec print(Term) -> chars().

  -doc """
  Pretty-print a term.
  Types: `Term :: term(), Options :: print_options()`.
  """.
  -spec print(Term, Options) -> chars().

  -doc """
  Equivalent to print(Term, #{column => Column, line_length => LineLength, depth => Depth}).
  Types: `Term :: term(), Column :: non_neg_integer(), LineLength :: non_neg_integer(), Depth :: depth()`.
  """.
  -spec print(Term, Column, LineLength, Depth) -> chars().

  -doc """
  Returns true if Term is a flat list of printable ISO Latin-1 characters, otherwise false.
  Types: `Term :: term()`.
  """.
  -spec printable_latin1_list(Term) -> boolean().

  -doc """
  Returns true if Term is a flat list of printable characters, otherwise false.
  Types: `Term :: term()`.
  """.
  -spec printable_list(Term) -> boolean().

  -doc """
  Returns true if Term is a flat list of printable Unicode characters, otherwise false.
  Types: `Term :: term()`.
  """.
  -spec printable_unicode_list(Term) -> boolean().

  -doc """
  Returns a list corresponding to the specified format string, where control sequences have been replaced with corresponding tuples. This list can be passed to:
  Types: `Format :: io:format(), Data :: [term()], FormatList :: [char() | format_spec()]`.
  """.
  -spec scan_format(Format, Data) -> FormatList.

  -doc """
  For details, see scan_format/2.
  Types: `FormatList :: [char() | format_spec()], Format :: io:format(), Data :: [term()]`.
  """.
  -spec unscan_format(FormatList) -> {Format, Data}.

  -doc """
  Equivalent to write(Term, -1).
  Types: `Term :: term()`.
  """.
  -spec write(Term) -> chars().

  -doc """
  Returns a character list that represents Term. Option Depth controls the depth of the structures written.
  Types: `Term :: term(), Depth :: depth(); (Term, Options) -> chars() when Term :: term(), Options :: [Option], Option :: {chars_limit, CharsLimit} | {depth, Depth} | {encoding, latin1 | utf8 | unicode} | {maps_order, maps:iterator_order()}, CharsLimit :: chars_limit(), Depth :: depth()`.
  """.
  -spec write(Term, Depth) -> chars().

  -doc """
  Returns the list of characters needed to print atom Atom.
  Types: `Atom :: atom()`.
  """.
  -spec write_atom(Atom) -> chars().

  -doc """
  Returns the list of characters needed to print atom Atom. Non-Latin-1 characters are escaped.
  Types: `Atom :: atom()`.
  """.
  -spec write_atom_as_latin1(Atom) -> latin1_string().

  -doc """
  Returns the list of characters needed to print a character constant in the Unicode character set.
  Types: `Char :: char()`.
  """.
  -spec write_char(Char) -> chars().

  -doc """
  Returns the list of characters needed to print a character constant in the Unicode character set. Non-Latin-1 characters are escaped.
  Types: `Char :: char()`.
  """.
  -spec write_char_as_latin1(Char) -> latin1_string().

  -doc """
  Returns the list of characters needed to print a character constant in the ISO Latin-1 character set.
  Types: `Latin1Char :: unicode:latin1_char()`.
  """.
  -spec write_latin1_char(Latin1Char) -> latin1_string().

  -doc """
  Returns the list of characters needed to print Latin1String as a string.
  Types: `Latin1String :: latin1_string()`.
  """.
  -spec write_latin1_string(Latin1String) -> latin1_string().

  -doc """
  Returns the list of characters needed to print String as a string.
  Types: `String :: string()`.
  """.
  -spec write_string(String) -> chars().

  -doc """
  Returns the list of characters needed to print String as a string. Non-Latin-1 characters are escaped.
  Types: `String :: string()`.
  """.
  -spec write_string_as_latin1(String) -> latin1_string().
