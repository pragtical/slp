-doc """
Erlang/OTP stdlib module. Call its exports as `epp:Function(Args)`.
""".
-module(epp).

  -doc """
  Closes the preprocessing of a file.
  Types: `Epp :: epp_handle()`.
  """.
  -spec close(Epp) -> ok.

  -doc """
  Returns the default encoding of Erlang source files.
  """.
  -spec default_encoding() -> source_encoding().

  -doc """
  Returns a string representation of an encoding. The string is recognized by read_encoding/1,2, read_encoding_from_binary/1,2, and set_encoding/1,2 as a valid encoding.
  Types: `Encoding :: source_encoding()`.
  """.
  -spec encoding_to_string(Encoding) -> string().

  -doc """
  Takes an ErrorDescriptor and returns a string that describes the error or warning. This function is usually called implicitly when processing an ErrorInfo structure (see section Error Information).
  Types: `ErrorDescriptor :: term()`.
  """.
  -spec format_error(ErrorDescriptor) -> io_lib:chars().

  -doc """
  Opens a file for preprocessing.
  Types: `Options :: [{default_encoding, DefEncoding :: source_encoding()} | {includes, IncludePath :: [DirectoryName :: file:name()]} | {source_name, SourceName :: file:name()} | {deterministic, Enabled :: boolean()} | {macros, PredefMacros :: macros()} | {name, FileName :: file:name()} | {location, StartLocation :: erl_anno:location()} | {fd, FileDescriptor :: file:io_device()} | extra | {compiler_internal, [term()]}], Epp :: epp_handle(), Extra :: [{encoding, source_encoding() | none}], ErrorDescriptor :: term()`.
  """.
  -spec open(Options) -> {ok, Epp} | {ok, Epp, Extra} | {error, ErrorDescriptor}.

  -doc """
  Equivalent to epp:open([{name, FileName}, {includes, IncludePath}]).
  Types: `FileName :: file:name(), IncludePath :: [DirectoryName :: file:name()], Epp :: epp_handle(), ErrorDescriptor :: term()`.
  """.
  -spec open(FileName, IncludePath) -> {ok, Epp} | {error, ErrorDescriptor}.

  -doc """
  Equivalent to epp:open([{name, FileName}, {includes, IncludePath}, {macros, PredefMacros}]).
  Types: `FileName :: file:name(), IncludePath :: [DirectoryName :: file:name()], PredefMacros :: macros(), Epp :: epp_handle(), ErrorDescriptor :: term()`.
  """.
  -spec open(FileName, IncludePath, PredefMacros) -> {ok, Epp} | {error, ErrorDescriptor}.

  -doc """
  Returns the next Erlang form from the opened Erlang source file. Tuple {eof, Location} is returned at the end of the file. The first form corresponds to an implicit attribute -file(File,1)., where File is the file name.
  Types: `Epp :: epp_handle(), AbsForm :: erl_parse:abstract_form(), Location :: erl_anno:location(), ErrorInfo :: erl_scan:error_info() | erl_parse:error_info(), WarningInfo :: warning_info()`.
  """.
  -spec parse_erl_form(Epp) -> {ok, AbsForm} | {error, ErrorInfo} | {warning, WarningInfo} | {eof, Location}.

  -doc """
  Preprocesses and parses an Erlang source file. Notice that tuple {eof, Location} returned at the end of the file is included as a "form".
  Types: `FileName :: file:name(), Options :: [{includes, IncludePath :: [DirectoryName :: file:name()]} | {source_name, SourceName :: file:name()} | {macros, PredefMacros :: macros()} | {default_encoding, DefEncoding :: source_encoding()} | {location, StartLocation :: erl_anno:location()} | {reserved_word_fun, Fun :: fun((atom()) -> boolean())} | {features, [Feature :: atom()]} | {deterministic, boolean()} | extra | {compiler_internal, [term()]}], Form :: erl_parse:abstract_form() | {error, ErrorInfo} | {eof, Location}, Location :: erl_anno:location(), ErrorInfo :: erl_scan:error_info() | erl_parse:error_info(), Extra :: [{encoding, source_encoding() | none}], OpenError :: file:posix() | badarg | system_limit`.
  """.
  -spec parse_file(FileName, Options) -> {ok, [Form]} | {ok, [Form], Extra} | {error, OpenError}.

  -doc """
  Equivalent to epp:parse_file(FileName, [{includes, IncludePath}, {macros, PredefMacros}]).
  Types: `FileName :: file:name(), IncludePath :: [DirectoryName :: file:name()], Form :: erl_parse:abstract_form() | {error, ErrorInfo} | {eof, Location}, PredefMacros :: macros(), Location :: erl_anno:location(), ErrorInfo :: erl_scan:error_info() | erl_parse:error_info(), OpenError :: file:posix() | badarg | system_limit`.
  """.
  -spec parse_file(FileName, IncludePath, PredefMacros) -> {ok, [Form]} | {error, OpenError}.

  -doc """
  Equivalent to read_encoding/2.
  Types: `FileName :: file:name()`.
  """.
  -spec read_encoding(FileName) -> source_encoding() | none.

  -doc """
  Read the encoding from a file. Returns the read encoding, or none if no valid encoding is found.
  Types: `FileName :: file:name(), Options :: [Option], Option :: {in_comment_only, boolean()}`.
  """.
  -spec read_encoding(FileName, Options) -> source_encoding() | none.

  -doc """
  Equivalent to read_encoding_from_binary/2.
  Types: `Binary :: binary()`.
  """.
  -spec read_encoding_from_binary(Binary) -> source_encoding() | none.

  -doc """
  Read the encoding from a binary. Returns the read encoding, or none if no valid encoding is found.
  Types: `Binary :: binary(), Options :: [Option], Option :: {in_comment_only, boolean()}`.
  """.
  -spec read_encoding_from_binary(Binary, Options) -> source_encoding() | none.

  -doc """
  Returns the raw tokens of the next Erlang form from the opened Erlang source file. A tuple {eof, Line} is returned at the end of the file. The first form corresponds to an implicit attribute -file(File,1)., where File is the file name.
  Types: `Epp :: epp_handle(), Tokens :: erl_scan:tokens(), Line :: erl_anno:line(), ErrorInfo :: erl_scan:error_info() | erl_parse:error_info(), WarningInfo :: warning_info()`.
  """.
  -spec scan_erl_form(Epp) -> {ok, Tokens} | {error, ErrorInfo} | {warning, WarningInfo} | {eof, Line}.

  -doc """
  Preprocesses an Erlang source file returning a list of the lists of raw tokens of each form. Notice that the tuple {eof, Line} returned at the end of the file is included as a "form", and any failures to scan a form are included in the list as tuples {error, ErrorInfo}.
  Types: `FileName :: file:name(), Options :: [{includes, IncludePath :: [DirectoryName :: file:name()]} | {source_name, SourceName :: file:name()} | {macros, PredefMacros :: macros()} | {default_encoding, DefEncoding :: source_encoding()}], Form :: erl_scan:tokens() | {error, ErrorInfo} | {eof, Loc}, Loc :: erl_anno:location(), ErrorInfo :: erl_scan:error_info(), Extra :: [{encoding, source_encoding() | none}], OpenError :: file:posix() | badarg | system_limit`.
  """.
  -spec scan_file(FileName, Options) -> {ok, [Form], Extra} | {error, OpenError}.

  -doc """
  Reads the encoding from an I/O device and sets the encoding of the device accordingly. The position of the I/O device referenced by File is not affected. If no valid encoding can be read from the I/O device, the encoding of the I/O device is set to the default encoding.
  Types: `File :: io:device()`.
  """.
  -spec set_encoding(File) -> source_encoding() | none.

  -doc """
  Reads the encoding from an I/O device and sets the encoding of the device accordingly. The position of the I/O device referenced by File is not affected. If no valid encoding can be read from the I/O device, the encoding of the I/O device is set to the encoding specified by Default.
  Types: `Default :: source_encoding(), File :: io:device()`.
  """.
  -spec set_encoding(File, Default) -> source_encoding() | none.
