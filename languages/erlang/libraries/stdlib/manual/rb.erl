-doc """
Erlang/OTP sasl module. Call its exports as `rb:Function(Args)`.
""".
-module(rb).

  -doc """
  Equivalent to filter/2.
  Types: `Filters :: [filter()]`.
  """.
  -spec filter(Filters) -> term().

  -doc """
  Displays the reports that match the provided filters.
  Types: `Filters :: [filter()], Dates :: {DateFrom, DateTo} | {DateFrom, from} | {DateTo, to}, DateFrom :: calendar:datetime(), DateTo :: calendar:datetime()`.
  """.
  -spec filter(Filters, Dates) -> term().

  -doc """
  All reports matching the regular expression RegExp are displayed. RegExp can be any of the following:
  """.
  -spec grep(RegExp :: regexp()) -> term().

  -doc """
  Equivalent to help().
  """.
  -spec h() -> term().

  -doc """
  Displays online help information.
  """.
  -spec help() -> term().

  -doc """
  Equivalent to list(all).
  """.
  -spec list() -> term().

  -doc """
  Lists all reports loaded in rb_server. Each report is given a unique number that can be used as a reference to the report in function show/1.
  """.
  -spec list(Type :: type()) -> term().

  -doc """
  Equivalent to log_list(all).
  """.
  -spec log_list() -> term().

  -doc """
  Same as functions list/0 or list/1, but the result is printed to a log file, if set; otherwise to standard_io.
  """.
  -spec log_list(Type :: type()) -> term().

  -doc """
  Equivalent to rescan([]).
  """.
  -spec rescan() -> term().

  -doc """
  Rescans the report directory. Options is the same as for function start/1.
  Types: `Options :: [option()]`.
  """.
  -spec rescan(Options) -> term().

  -doc """
  All reports are displayed.
  """.
  -spec show() -> term().

  -doc """
  If argument Report is specified as one of the values of type(), all loaded reports of that type are displayed. If Report is specified as an integer, the report with this reference number is displayed.
  Types: `Report :: integer() | type()`.
  """.
  -spec show(Report) -> term().

  -doc """
  Equivalent to start([]).
  """.
  -spec start() -> term().

  -doc """
  Function start/1 starts rb_server with the specified options, whereas function start/0 starts with default options.
  Types: `Options :: [option()]`.
  """.
  -spec start(Options) -> term().

  -doc """
  Redirects all report output from the RB tool to the specified file, registered name, or io_device.
  Types: `FileName :: string() | atom() | pid()`.
  """.
  -spec start_log(FileName) -> term().

  -doc """
  Stops rb_server.
  """.
  -spec stop() -> term().

  -doc """
  Closes the log file. The output from the RB tool is directed to standard_io.
  """.
  -spec stop_log() -> term().
