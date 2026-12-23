-doc """
Erlang/OTP kernel module. Call its exports as `error_logger:Function(Args)`.
""".
-module(error_logger).

  -doc """
  Equivalent to add_report_handler(Handler, []).
  Types: `Handler :: module()`.
  """.
  -spec add_report_handler(Handler) -> any().

  -doc """
  Adds a new event handler to the error logger. The event handler must be implemented as a gen_event callback module.
  Types: `Handler :: module(), Args :: gen_event:handler_args(), Result :: gen_event:add_handler_ret()`.
  """.
  -spec add_report_handler(Handler, Args) -> Result.

  -doc """
  Deletes an event handler from the error logger by calling gen_event:delete_handler(error_logger, Handler, []).
  Types: `Handler :: module(), Result :: gen_event:del_handler_ret()`.
  """.
  -spec delete_report_handler(Handler) -> Result.

  -doc """
  Equivalent to error_msg(Format, []).
  Types: `Format :: string()`.
  """.
  -spec error_msg(Format) -> ok.

  -doc """
  Log a standard error event. The Format and Data arguments are the same as the arguments of io:format/2 in STDLIB.
  Types: `Format :: string(), Data :: list()`.
  """.
  -spec error_msg(Format, Data) -> ok.

  -doc """
  Log a standard error event. Error logger forwards the event to Logger, including metadata that allows backwards compatibility with legacy error logger event handlers.
  Types: `Report :: report()`.
  """.
  -spec error_report(Report) -> ok.

  -doc """
  Log a user-defined error event. Error logger forwards the event to Logger, including metadata that allows backwards compatibility with legacy error logger event handlers.
  Types: `Type :: term(), Report :: report()`.
  """.
  -spec error_report(Type, Report) -> ok.

  -doc """
  Equivalent to error_msg(Format, Data).
  Types: `Format :: string(), Data :: list()`.
  """.
  -spec format(Format, Data) -> ok.

  -doc """
  Returns max(10, Depth), where Depth is the value of error_logger_format_depth in the Kernel application, if Depth is an integer. Otherwise, unlimited is returned.
  """.
  -spec get_format_depth() -> unlimited | pos_integer().

  -doc """
  Equivalent to info_msg(Format, []).
  Types: `Format :: string()`.
  """.
  -spec info_msg(Format) -> ok.

  -doc """
  Log a standard information event. The Format and Data arguments are the same as the arguments of io:format/2 in STDLIB.
  Types: `Format :: string(), Data :: list()`.
  """.
  -spec info_msg(Format, Data) -> ok.

  -doc """
  Log a standard information event. Error logger forwards the event to Logger, including metadata that allows backwards compatibility with legacy error logger event handlers.
  Types: `Report :: report()`.
  """.
  -spec info_report(Report) -> ok.

  -doc """
  Log a user-defined information event. Error logger forwards the event to Logger, including metadata that allows backwards compatibility with legacy error logger event handlers.
  Types: `Type :: any(), Report :: report()`.
  """.
  -spec info_report(Type, Report) -> ok.

  -doc """
  Enables or disables printout of standard events to a file.
  Types: `Filename :: file:name(), OpenReason :: allready_have_logfile | open_error(); (Request :: close) -> ok | {error, CloseReason} when CloseReason :: module_not_found; (Request :: filename) -> Filename | {error, FilenameReason} when Filename :: file:name(), FilenameReason :: no_log_file`.
  """.
  -spec logfile(Request :: {open, Filename}) -> ok | {error, OpenReason}.

  -doc """
  Enables (Flag == true) or disables (Flag == false) printout of standard events to the terminal.
  Types: `Flag :: boolean()`.
  """.
  -spec tty(Flag) -> ok.

  -doc """
  Returns the current mapping for warning events.
  Types: `Tag :: error | warning | info`.
  """.
  -spec warning_map() -> Tag.

  -doc """
  Equivalent to warning_msg(Format, []).
  Types: `Format :: string()`.
  """.
  -spec warning_msg(Format) -> ok.

  -doc """
  Log a standard warning event. The Format and Data arguments are the same as the arguments of io:format/2 in STDLIB.
  Types: `Format :: string(), Data :: list()`.
  """.
  -spec warning_msg(Format, Data) -> ok.

  -doc """
  Log a standard warning event. Error logger forwards the event to Logger, including metadata that allows backwards compatibility with legacy error logger event handlers.
  Types: `Report :: report()`.
  """.
  -spec warning_report(Report) -> ok.

  -doc """
  Log a user-defined warning event. Error logger forwards the event to Logger, including metadata that allows backwards compatibility with legacy error logger event handlers.
  Types: `Type :: any(), Report :: report()`.
  """.
  -spec warning_report(Type, Report) -> ok.
