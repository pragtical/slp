-doc """
Erlang/OTP stdlib module. Call its exports as `io:Function(Args)`.
""".
-module(io).

  -doc """
  Equivalent to columns(standard_io).
  """.
  -spec columns() -> {ok, pos_integer()} | {error, enotsup}.

  -doc """
  Retrieves the number of columns of the IoDevice (that is, the width of a terminal).
  Types: `IoDevice :: device()`.
  """.
  -spec columns(IoDevice) -> {ok, pos_integer()} | {error, enotsup}.

  -doc """
  Equivalent to format(Format, []).
  Types: `Format :: format()`.
  """.
  -spec format(Format) -> ok.

  -doc """
  Equivalent to format(standard_io, Format, Data).
  Types: `Format :: format(), Data :: [term()]`.
  """.
  -spec format(Format, Data) -> ok.

  -doc """
  Equivalent to fwrite(IoDevice, Format, Data).
  Types: `IoDevice :: device(), Format :: format(), Data :: [term()]`.
  """.
  -spec format(IoDevice, Format, Data) -> ok.

  -doc """
  Equivalent to fread(standard_io, Prompt, Format).
  Types: `Prompt :: prompt(), Format :: format(), Result :: {ok, Terms :: [term()]} | eof | {error, What :: term()}`.
  """.
  -spec fread(Prompt, Format) -> Result.

  -doc """
  Reads characters from IoDevice, prompting it with Prompt. Interprets the characters in accordance with Format.
  Types: `IoDevice :: device(), Prompt :: prompt(), Format :: format(), Result :: {ok, Terms :: [term()]} | {error, {fread, FreadError :: io_lib:fread_error()}} | server_no_data()`.
  """.
  -spec fread(IoDevice, Prompt, Format) -> Result.

  -doc """
  Equivalent to fwrite(Format, []).
  Types: `Format :: format()`.
  """.
  -spec fwrite(Format) -> ok.

  -doc """
  Equivalent to fwrite(standard_io, Format, Data).
  Types: `Format :: format(), Data :: [term()]`.
  """.
  -spec fwrite(Format, Data) -> ok.

  -doc """
  Writes the items in Data on the IoDevice in accordance with Format.
  Types: `IoDevice :: device(), Format :: format(), Data :: [term()]`.
  """.
  -spec fwrite(IoDevice, Format, Data) -> ok.

  -doc """
  Equivalent to get_chars(standard_io, Prompt, Count).
  Types: `Prompt :: prompt(), Count :: non_neg_integer(), Data :: string() | unicode:unicode_binary()`.
  """.
  -spec get_chars(Prompt, Count) -> Data | server_no_data().

  -doc """
  Reads Count characters from IoDevice, prompting it with Prompt.
  Types: `IoDevice :: device(), Prompt :: prompt(), Count :: non_neg_integer(), Data :: string() | unicode:unicode_binary()`.
  """.
  -spec get_chars(IoDevice, Prompt, Count) -> Data | server_no_data().

  -doc """
  Equivalent to get_line(standard_io, Prompt).
  Types: `Prompt :: prompt(), Data :: string() | unicode:unicode_binary()`.
  """.
  -spec get_line(Prompt) -> Data | server_no_data().

  -doc """
  Reads a line from IoDevice, prompting it with Prompt.
  Types: `IoDevice :: device(), Prompt :: prompt(), Data :: string() | unicode:unicode_binary()`.
  """.
  -spec get_line(IoDevice, Prompt) -> Data | server_no_data().

  -doc """
  Reads a password from user/0. Works just as get_line/2 except that the typed characters are not printed to the terminal.
  Types: `Data :: string() | unicode:unicode_binary()`.
  """.
  -spec get_password() -> Data | server_no_data().

  -doc """
  Equivalent to getopts(standard_io).
  Types: `Reason :: term()`.
  """.
  -spec getopts() -> [getopt()] | {error, Reason}.

  -doc """
  Requests all available options and their current values for a IoDevice.
  Types: `IoDevice :: device(), Reason :: term()`.
  """.
  -spec getopts(IoDevice) -> [getopt()] | {error, Reason}.

  -doc """
  Equivalent to nl(standard_io).
  """.
  -spec nl() -> ok.

  -doc """
  Writes new line to the standard output (IoDevice).
  Types: `IoDevice :: device()`.
  """.
  -spec nl(IoDevice) -> ok.

  -doc """
  Equivalent to parse_erl_exprs(standard_io, Prompt).
  Types: `Prompt :: prompt(), Result :: parse_ret()`.
  """.
  -spec parse_erl_exprs(Prompt) -> Result.

  -doc """
  Equivalent to parse_erl_exprs(IoDevice, Prompt, 1).
  Types: `IoDevice :: device(), Prompt :: prompt(), Result :: parse_ret()`.
  """.
  -spec parse_erl_exprs(IoDevice, Prompt) -> Result.

  -doc """
  Equivalent to parse_erl_exprs(IoDevice, Prompt, StartLocation, []).
  Types: `IoDevice :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Result :: parse_ret()`.
  """.
  -spec parse_erl_exprs(IoDevice, Prompt, StartLocation) -> Result.

  -doc """
  Reads data from IoDevice, prompting it with Prompt.
  Types: `IoDevice :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Options :: erl_scan:options(), Result :: parse_ret()`.
  """.
  -spec parse_erl_exprs(IoDevice, Prompt, StartLocation, Options) -> Result.

  -doc """
  Equivalent to parse_erl_form(standard_io, Prompt).
  Types: `Prompt :: prompt(), Result :: parse_form_ret()`.
  """.
  -spec parse_erl_form(Prompt) -> Result.

  -doc """
  Equivalent to parse_erl_form(IoDevice, Prompt, 1).
  Types: `IoDevice :: device(), Prompt :: prompt(), Result :: parse_form_ret()`.
  """.
  -spec parse_erl_form(IoDevice, Prompt) -> Result.

  -doc """
  Equivalent to parse_erl_form(IoDevice, Prompt, StartLocation, []).
  Types: `IoDevice :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Result :: parse_form_ret()`.
  """.
  -spec parse_erl_form(IoDevice, Prompt, StartLocation) -> Result.

  -doc """
  Reads data from IoDevice, prompting it with Prompt.
  Types: `IoDevice :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Options :: erl_scan:options(), Result :: parse_form_ret()`.
  """.
  -spec parse_erl_form(IoDevice, Prompt, StartLocation, Options) -> Result.

  -doc """
  Returns the user-requested range of printable Unicode characters.
  """.
  -spec printable_range() -> unicode | latin1.

  -doc """
  Equivalent to put_chars(standard_io, CharData).
  Types: `CharData :: unicode:chardata()`.
  """.
  -spec put_chars(CharData) -> ok.

  -doc """
  Writes the characters of CharData to the IoDevice.
  Types: `IoDevice :: device(), CharData :: unicode:chardata()`.
  """.
  -spec put_chars(IoDevice, CharData) -> ok.

  -doc """
  Equivalent to read(standard_io, Prompt).
  Types: `Prompt :: prompt(), Result :: {ok, Term :: term()} | server_no_data() | {error, ErrorInfo}, ErrorInfo :: erl_scan:error_info() | erl_parse:error_info()`.
  """.
  -spec read(Prompt) -> Result.

  -doc """
  Reads a term Term from the standard input (IoDevice), prompting it with Prompt.
  Types: `IoDevice :: device(), Prompt :: prompt(), Result :: {ok, Term :: term()} | server_no_data() | {error, ErrorInfo}, ErrorInfo :: erl_scan:error_info() | erl_parse:error_info()`.
  """.
  -spec read(IoDevice, Prompt) -> Result.

  -doc """
  Equivalent to read(IoDevice, Prompt, StartLocation, []).
  Types: `IoDevice :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Result :: {ok, Term :: term(), EndLocation :: erl_anno:location()} | {eof, EndLocation :: erl_anno:location()} | server_no_data() | {error, ErrorInfo, ErrorLocation :: erl_anno:location()}, ErrorInfo :: erl_scan:error_info() | erl_parse:error_info()`.
  """.
  -spec read(IoDevice, Prompt, StartLocation) -> Result.

  -doc """
  Reads a term Term from IoDevice, prompting it with Prompt.
  Types: `IoDevice :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Options :: erl_scan:options(), Result :: {ok, Term :: term(), EndLocation :: erl_anno:location()} | {eof, EndLocation :: erl_anno:location()} | server_no_data() | {error, ErrorInfo, ErrorLocation :: erl_anno:location()}, ErrorInfo :: erl_scan:error_info() | erl_parse:error_info()`.
  """.
  -spec read(IoDevice, Prompt, StartLocation, Options) -> Result.

  -doc """
  Equivalent to rows(standard_io).
  """.
  -spec rows() -> {ok, pos_integer()} | {error, enotsup}.

  -doc """
  Retrieves the number of rows of IoDevice (that is, the height of a terminal).
  Types: `IoDevice :: device()`.
  """.
  -spec rows(IoDevice) -> {ok, pos_integer()} | {error, enotsup}.

  -doc """
  Equivalent to scan_erl_exprs(standard_io, Prompt).
  Types: `Prompt :: prompt(), Result :: erl_scan:tokens_result() | server_no_data()`.
  """.
  -spec scan_erl_exprs(Prompt) -> Result.

  -doc """
  Equivalent to scan_erl_exprs(Device, Prompt, 1).
  Types: `Device :: device(), Prompt :: prompt(), Result :: erl_scan:tokens_result() | server_no_data()`.
  """.
  -spec scan_erl_exprs(Device, Prompt) -> Result.

  -doc """
  Equivalent to scan_erl_exprs(Device, Prompt, StartLocation, []).
  Types: `Device :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Result :: erl_scan:tokens_result() | server_no_data()`.
  """.
  -spec scan_erl_exprs(Device, Prompt, StartLocation) -> Result.

  -doc """
  Reads data from IoDevice, prompting it with Prompt.
  Types: `Device :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Options :: erl_scan:options(), Result :: erl_scan:tokens_result() | server_no_data()`.
  """.
  -spec scan_erl_exprs(Device, Prompt, StartLocation, Options) -> Result.

  -doc """
  Equivalent to scan_erl_form(standard_io, Prompt).
  Types: `Prompt :: prompt(), Result :: erl_scan:tokens_result() | server_no_data()`.
  """.
  -spec scan_erl_form(Prompt) -> Result.

  -doc """
  Equivalent to scan_erl_form(IoDevice, Prompt, 1).
  Types: `IoDevice :: device(), Prompt :: prompt(), Result :: erl_scan:tokens_result() | server_no_data()`.
  """.
  -spec scan_erl_form(IoDevice, Prompt) -> Result.

  -doc """
  Equivalent to scan_erl_form(IoDevice, Prompt, StartLocation, []).
  Types: `IoDevice :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Result :: erl_scan:tokens_result() | server_no_data()`.
  """.
  -spec scan_erl_form(IoDevice, Prompt, StartLocation) -> Result.

  -doc """
  Reads data from IoDevice, prompting it with Prompt.
  Types: `IoDevice :: device(), Prompt :: prompt(), StartLocation :: erl_anno:location(), Options :: erl_scan:options(), Result :: erl_scan:tokens_result() | server_no_data()`.
  """.
  -spec scan_erl_form(IoDevice, Prompt, StartLocation, Options) -> Result.

  -doc """
  Equivalent to setopts(standard_io, Opts).
  Types: `Opts :: [setopt()], Reason :: term()`.
  """.
  -spec setopts(Opts) -> ok | {error, Reason}.

  -doc """
  Set options for IoDevice. Possible options and values vary depending on the I/O device.
  Types: `IoDevice :: device(), Opts :: [setopt()], Reason :: term()`.
  """.
  -spec setopts(IoDevice, Opts) -> ok | {error, Reason}.

  -doc """
  Equivalent to write(standard_io, Term).
  Types: `Term :: term()`.
  """.
  -spec write(Term) -> ok.

  -doc """
  Writes term Term to IoDevice.
  Types: `IoDevice :: device(), Term :: term()`.
  """.
  -spec write(IoDevice, Term) -> ok.
