-doc """
Erlang/OTP snmp module. Call its exports as `snmp:Function(Args)`.
""".
-module(snmp).

  -doc """
  Utility function for converting a value of type BITS to OCTET-STRING, according to RFC1906, section 8.
  Types: `B :: bits()`.
  """.
  -spec bits_to_octet_string(B) -> octet_string().

  -doc """
  Changes the log size of the Audit Trail Log. The application must be configured to use the audit trail log function. Please refer to disk_log(3) in Kernel Reference Manual for a description of how to change the log size.
  Types: `LogName :: string(), NewSize :: log_size(), Reason :: term()`.
  """.
  -spec change_log_size(LogName, NewSize) -> ok | {error, Reason}.

  -doc """
  A simple interactive configuration tool. Simple configuration files can be generated, but more complex configurations still have to be edited manually.
  Types: `Reason :: term()`.
  """.
  -spec config() -> ok | {error, Reason}.

  -doc """
  Returns current date and time as the data type DateAndTime, as specified in RFC1903. This is an OCTET STRING.
  Types: `DateAndTime :: rfc1903_date_and_time()`.
  """.
  -spec date_and_time() -> DateAndTime.

  -doc """
  Equivalent to date_and_time_to_string/2.
  Types: `DAT :: rfc1903_date_and_time()`.
  """.
  -spec date_and_time_to_string(DAT) -> string().

  -doc """
  Converts a DateAndTime list to a printable string, according to the DISPLAY-HINT definition in RFC2579.
  Types: `DAT :: rfc1903_date_and_time(), Validate :: date_and_time_validator()`.
  """.
  -spec date_and_time_to_string(DAT, Validate) -> string().

  -doc """
  Converts a DateAndTime list to a printable string, according to the DISPLAY-HINT definition in RFC2579, with the extension that it also allows the values "hours from UTC" = 14 together with "minutes from UTC" = 0.
  Types: `DAT :: rfc1903_date_and_time()`.
  """.
  -spec date_and_time_to_string2(DAT) -> string().

  -doc """
  Converts a DateAndTime list to a list of possible universal time(s). The universal time value on the same format as defined in calendar(3).
  Types: `DAT :: rfc1903_date_and_time(), UTCs :: [calendar:datetime1970()]`.
  """.
  -spec date_and_time_to_universal_time_dst(DAT) -> UTCs.

  -doc """
  Stop the tracer.
  """.
  -spec disable_trace() -> void().

  -doc """
  Starts a dbg tracer that prints trace events to stdout (using plain io:format after a minor formatting).
  """.
  -spec enable_trace() -> void().

  -doc """
  Converts a local time value to a list of possible DateAndTime list(s). The local time value on the same format as defined in calendar(3).
  Types: `Local :: calendar:datetime1970(), DATs :: [rfc1903_date_and_time()]`.
  """.
  -spec local_time_to_date_and_time_dst(Local) -> DATs.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: string(), Mibs :: [mib_name()], LogName :: string(), LogFile :: string(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: string(), Mibs :: [mib_name()], LogName :: string(), LogFile :: string(), Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName, LogFile, Start) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: string(), Mibs :: [mib_name()], LogName :: string(), LogFile :: string(), Start :: null | log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_io/7.
  Types: `LogDir :: string(), Mibs :: [mib_name()], LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, LogName, LogFile, Start, Stop) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: string(), Mibs :: [mib_name()], LogName :: string(), LogFile :: string(), Start :: null | log_time(), Stop :: null | log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile, Block, Start) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Converts an Audit Trail Log to a readable format and prints it on stdio. See log_to_txt/8 for more info.
  Types: `LogDir :: string(), Mibs :: [mib_name()], LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | log_time(), Stop :: null | log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_io(LogDir, Mibs, LogName, LogFile, Block, Start, Stop) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: string(), Mibs :: [mib_name()], OutFile :: string(), LogName :: string(), LogFile :: string(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_txt(LogDir, Mibs, OutFile, LogName, LogFile) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: string(), Mibs :: [mib_name()], OutFile :: string(), LogName :: string(), LogFile :: string(), Block :: boolean(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, OutFile, LogName, LogFile, Start) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: string(), Mibs :: [mib_name()], OutFile :: string(), LogName :: string(), LogFile :: string(), Start :: null | log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_txt(LogDir, Mibs, OutFile, LogName, LogFile, Block) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Equivalent to log_to_txt/8.
  Types: `LogDir :: string(), Mibs :: [mib_name()], OutFile :: string(), LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term(); (LogDir, Mibs, OutFile, LogName, LogFile, Start, Stop) -> ok | {ok, Cnt} | {error, Reason} when LogDir :: string(), Mibs :: [mib_name()], OutFile :: string(), LogName :: string(), LogFile :: string(), Start :: null | log_time(), Stop :: null | log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_txt(LogDir, Mibs, OutFile, LogName, LogFile, Block, Start) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Converts an Audit Trail Log to a readable text file, where each item has a trailing TAB character, and any TAB character in the body of an item has been replaced by ESC TAB.
  Types: `LogDir :: string(), Mibs :: [mib_name()], OutFile :: string(), LogName :: string(), LogFile :: string(), Block :: boolean(), Start :: null | log_time(), Stop :: null | log_time(), Cnt :: {NumOK, NumERR}, NumOK :: non_neg_integer(), NumERR :: pos_integer(), Reason :: term()`.
  """.
  -spec log_to_txt(LogDir, Mibs, OutFile, LogName, LogFile, Block, Start, Stop) -> ok | {ok, Cnt} | {error, Reason}.

  -doc """
  Utility function for converting a value of type OCTET-STRING to BITS, according to RFC1906, section 8.
  Types: `S :: octet_string()`.
  """.
  -spec octet_string_to_bits(S) -> bits().

  -doc """
  Generates a key that can be used as an authentication or privacy key using MD5, SHA, SHA224, SHA256, SHA384 or SHA512. The key is localized for EngineID.
  Types: `Algorithm :: algorithm(), Passwd :: string(), EngineID :: string(), Key :: list()`.
  """.
  -spec passwd2localized_key(Algorithm, Passwd, EngineID) -> Key.

  -doc """
  Equivalent to print_version_info/1.
  """.
  -spec print_version_info() -> void().

  -doc """
  Utility function(s) to produce a formatted printout of the versions info generated by the versions1 function
  Types: `Prefix :: string() | non_neg_integer()`.
  """.
  -spec print_version_info(Prefix) -> void().

  -doc """
  Equivalent to print_versions/2.
  Types: `Versions :: [VersionInfo], VersionInfo :: term()`.
  """.
  -spec print_versions(Versions) -> void().

  -doc """
  Utility function to produce a formatted printout of the versions info generated by the versions1 and versions2 functions
  Types: `Prefix :: string() | non_neg_integer(), Versions :: [VersionInfo], VersionInfo :: term()`.
  """.
  -spec print_versions(Prefix, Versions) -> void().

  -doc """
  Read a compiled mib.
  Types: `FileName :: string(), Mib :: mib(), Reason :: term()`.
  """.
  -spec read_mib(FileName) -> {ok, Mib} | {error, Reason}.

  -doc """
  This function is used to reset (disable) trace for the given module(s).
  Types: `Targets :: module() | [module()]`.
  """.
  -spec reset_trace(Targets) -> void().

  -doc """
  This function is used to set up default trace on function(s) for the given module or modules. The scope of the trace will be all exported functions (both the call info and the return value). Timestamp info will also be included.
  Types: `Targets :: module() | [module() | {module(), [TargetOpt]}], TargetOpt :: {return_trace, boolean()} | {scope, Scope}, Scope :: all_functions | exported_functions | FunctionName | {FunctionName, FunctionArity}, FunctionName :: atom(), FunctionArity :: non_neg_integer()`.
  """.
  -spec set_trace(Targets) -> void().

  -doc """
  This function is used to set up trace on function(s) for the given module or modules.
  Types: `Targets :: module() | [module() | {module(), [TargetOpt]}], TargetOpt :: {return_trace, boolean()} | {scope, Scope}, Scope :: all_functions | exported_functions | FunctionName | {FunctionName, FunctionArity}, FunctionName :: atom(), FunctionArity :: non_neg_integer(), TraceOpts :: disable | [TraceOpt], TraceOpt :: {timestamp, boolean()} | TargetOpt`.
  """.
  -spec set_trace(Targets, TraceOpts) -> void().

  -doc """
  Equivalent to start/1.
  Types: `Reason :: term()`.
  """.
  -spec start() -> ok | {error, Reason}.

  -doc """
  Starts the SNMP application.
  Types: `Type :: p | permanent | tr | transient | te | temporary, Reason :: term()`.
  """.
  -spec start(Type) -> ok | {error, Reason}.

  -doc """
  Equivalent to start_agent/1.
  Types: `Reason :: term()`.
  """.
  -spec start_agent() -> ok | {error, Reason}.

  -doc """
  The SNMP application consists of several entities, of which the agent is one. This function starts the agent entity of the application.
  Types: `Type :: application:start_type(), Reason :: term()`.
  """.
  -spec start_agent(Type) -> ok | {error, Reason}.

  -doc """
  Equivalent to start_manager/1.
  Types: `Reason :: term()`.
  """.
  -spec start_manager() -> ok | {error, Reason}.

  -doc """
  The SNMP application consists of several entities, of which the manager is one. This function starts the manager entity of the application.
  Types: `Type :: application:start_type(), Reason :: term()`.
  """.
  -spec start_manager(Type) -> ok | {error, Reason}.

  -doc """
  Stops the SNMP application.
  Types: `Reason :: term()`.
  """.
  -spec stop() -> ok | {error, Reason}.

  -doc """
  Converts a universal time value to a DateAndTime list. The universal time value on the same format as defined in calendar(3).
  Types: `UTC :: calendar:datetime(), DateAndTime :: rfc1903_date_and_time()`.
  """.
  -spec universal_time_to_date_and_time(UTC) -> DateAndTime.

  -doc """
  Equivalent to validate_date_and_time/2.
  Types: `DateAndTime :: rfc1903_date_and_time()`.
  """.
  -spec validate_date_and_time(DateAndTime) -> boolean().

  -doc """
  Checks if DateAndTime is a correct DateAndTime value, as specified in RFC2579. This function can be used in instrumentation functions to validate a DateAndTime value.
  Types: `DateAndTime :: rfc1903_date_and_time(), Validate :: date_and_time_validator()`.
  """.
  -spec validate_date_and_time(DateAndTime, Validate) -> boolean().

  -doc """
  Equivalent to versions2/0.
  Types: `VersionsInfo :: [VersionInfo], VersionInfo :: term(), Reason :: term()`.
  """.
  -spec versions1() -> {ok, VersionsInfo} | {error, Reason}.

  -doc """
  Utility functions used to retrieve some system and application info.
  Types: `VersionsInfo :: [VersionInfo], VersionInfo :: term(), Reason :: term()`.
  """.
  -spec versions2() -> {ok, VersionsInfo} | {error, Reason}.
