-doc """
Erlang/OTP syntax_tools module. Call its exports as `epp_dodger:Function(Args)`.
""".
-module(epp_dodger).

  -doc """
  Equivalent to parse(IODevice, 1).
  """.
  -spec parse(file:io_device()) -> {ok, erl_syntax:forms()}.

  -doc """
  Equivalent to parse(IODevice, StartLocation, []).
  """.
  -spec parse(file:io_device(), erl_anno:location()) -> {ok, erl_syntax:forms()}.

  -doc """
  Reads and parses program text from an I/O stream.
  """.
  -spec parse(file:io_device(), erl_anno:location(), [option()]) -> {ok, erl_syntax:forms()}.

  -doc """
  Equivalent to parse_file(File, []).
  """.
  -spec parse_file(file:filename()) -> {ok, erl_syntax:forms()} | {error, errorinfo()}.

  -doc """
  Reads and parses a file.
  """.
  -spec parse_file(file:filename(), [option()]) -> {ok, erl_syntax:forms()} | {error, errorinfo()}.

  -doc """
  Equivalent to parse_form(IODevice, StartLocation, []).
  """.
  -spec parse_form(file:io_device(), erl_anno:location()) -> {ok, erl_syntax:forms(), erl_anno:location()} | {eof, erl_anno:location()} | {error, errorinfo(), erl_anno:location()}.

  -doc """
  Reads and parses a single program form from an I/O stream.
  """.
  -spec parse_form(file:io_device(), erl_anno:location(), [option()]) -> {ok, erl_syntax:forms(), erl_anno:location()} | {eof, erl_anno:location()} | {error, errorinfo(), erl_anno:location()}.

  -doc """
  Equivalent to quick_parse(IODevice, 1).
  """.
  -spec quick_parse(file:io_device()) -> {ok, erl_syntax:forms()}.

  -doc """
  Equivalent to quick_parse(IODevice, StartLocation, []).
  """.
  -spec quick_parse(file:io_device(), erl_anno:location()) -> {ok, erl_syntax:forms()}.

  -doc """
  Similar to parse/3, but does a more quick-and-dirty processing of the code.
  """.
  -spec quick_parse(file:io_device(), erl_anno:location(), [option()]) -> {ok, erl_syntax:forms()}.

  -doc """
  Equivalent to quick_parse_file(File, []).
  """.
  -spec quick_parse_file(file:filename()) -> {ok, erl_syntax:forms()} | {error, errorinfo()}.

  -doc """
  Similar to parse_file/2, but does a more quick-and-dirty processing of the code.
  """.
  -spec quick_parse_file(file:filename(), [option()]) -> {ok, erl_syntax:forms()} | {error, errorinfo()}.

  -doc """
  Equivalent to quick_parse_form(IODevice, StartLocation, []).
  """.
  -spec quick_parse_form(file:io_device(), erl_anno:location()) -> {ok, erl_syntax:forms(), erl_anno:location()} | {eof, erl_anno:location()} | {error, errorinfo(), erl_anno:location()}.

  -doc """
  Similar to parse_form/3, but does a more quick-and-dirty processing of the code. See quick_parse_file/2 for details.
  """.
  -spec quick_parse_form(file:io_device(), erl_anno:location(), [option()]) -> {ok, erl_syntax:forms(), erl_anno:location()} | {eof, erl_anno:location()} | {error, errorinfo(), erl_anno:location()}.

  -doc """
  Generates a string corresponding to the given token sequence.
  """.
  -spec tokens_to_string([term()]) -> string().
