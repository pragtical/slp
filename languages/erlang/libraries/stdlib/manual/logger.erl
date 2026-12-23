-doc """
Erlang/OTP kernel module. Call its exports as `logger:Function(Args)`.
""".
-module(logger).

  -doc """
  Add a handler with the given configuration.
  Types: `HandlerId :: logger_handler:id(), Module :: module(), Config :: logger_handler:config()`.
  """.
  -spec add_handler(HandlerId, Module, Config) -> ok | {error, term()}.

  -doc """
  Add a filter to the specified handler.
  Types: `HandlerId :: logger_handler:id(), FilterId :: filter_id(), Filter :: filter()`.
  """.
  -spec add_handler_filter(HandlerId, FilterId, Filter) -> ok | {error, term()}.

  -doc """
  Reads the application configuration parameter logger and calls add_handlers/1 with its contents.
  Types: `Application :: atom(); (HandlerConfig) -> ok | {error, term()} when HandlerConfig :: [config_handler()]`.
  """.
  -spec add_handlers(Application) -> ok | {error, term()}.

  -doc """
  Add a primary filter to Logger.
  Types: `FilterId :: filter_id(), Filter :: filter()`.
  """.
  -spec add_primary_filter(FilterId, Filter) -> ok | {error, term()}.

  -doc """
  Equivalent to alert(StringOrReport, #{}).
  """.
  -spec alert(String :: unicode:chardata()) -> ok; (Report :: report()) -> ok.

  -doc """
  Create a alert log event.
  """.
  -spec alert(String :: unicode:chardata(), Metadata :: metadata()) -> ok; (Report :: report(), Metadata :: metadata()) -> ok; (Format :: io:format(), Args :: [term()]) -> ok; (Fun :: msg_fun(), FunArgs :: term()) -> ok.

  -doc """
  Equivalent to log(alert, FormatOrFun, Args, Metadata).
  """.
  -spec alert(Format :: io:format(), Args :: [term()], Metadata :: metadata()) -> ok; (Fun :: msg_fun(), FunArgs :: term(), Metadata :: metadata()) -> ok.

  -doc """
  Compare the severity of two log levels. Returns gt if Level1 is more severe than Level2, lt if Level1 is less severe, and eq if the levels are equal.
  Types: `Level1 :: level() | all | none, Level2 :: level() | all | none`.
  """.
  -spec compare_levels(Level1, Level2) -> eq | gt | lt.

  -doc """
  Equivalent to critical(StringOrReport, #{}).
  """.
  -spec critical(String :: unicode:chardata()) -> ok; (Report :: report()) -> ok.

  -doc """
  Create a critical log event.
  """.
  -spec critical(String :: unicode:chardata(), Metadata :: metadata()) -> ok; (Report :: report(), Metadata :: metadata()) -> ok; (Format :: io:format(), Args :: [term()]) -> ok; (Fun :: msg_fun(), FunArgs :: term()) -> ok.

  -doc """
  Equivalent to log(critical, FormatOrFun, Args, Metadata).
  """.
  -spec critical(Format :: io:format(), Args :: [term()], Metadata :: metadata()) -> ok; (Fun :: msg_fun(), FunArgs :: term(), Metadata :: metadata()) -> ok.

  -doc """
  Equivalent to debug(StringOrReport, #{}).
  """.
  -spec debug(String :: unicode:chardata()) -> ok; (Report :: report()) -> ok.

  -doc """
  Create a debug log event.
  """.
  -spec debug(String :: unicode:chardata(), Metadata :: metadata()) -> ok; (Report :: report(), Metadata :: metadata()) -> ok; (Format :: io:format(), Args :: [term()]) -> ok; (Fun :: msg_fun(), FunArgs :: term()) -> ok.

  -doc """
  Equivalent to log(debug, FormatOrFun, Args, Metadata).
  """.
  -spec debug(Format :: io:format(), Args :: [term()], Metadata :: metadata()) -> ok; (Fun :: msg_fun(), FunArgs :: term(), Metadata :: metadata()) -> ok.

  -doc """
  Equivalent to emergency(StringOrReport, #{}).
  """.
  -spec emergency(String :: unicode:chardata()) -> ok; (Report :: report()) -> ok.

  -doc """
  Create a emergency log event.
  """.
  -spec emergency(String :: unicode:chardata(), Metadata :: metadata()) -> ok; (Report :: report(), Metadata :: metadata()) -> ok; (Format :: io:format(), Args :: [term()]) -> ok; (Fun :: msg_fun(), FunArgs :: term()) -> ok.

  -doc """
  Equivalent to log(emergency, FormatOrFun, Args, Metadata).
  """.
  -spec emergency(Format :: io:format(), Args :: [term()], Metadata :: metadata()) -> ok; (Fun :: msg_fun(), FunArgs :: term(), Metadata :: metadata()) -> ok.

  -doc """
  Equivalent to error(StringOrReport, #{}).
  """.
  -spec error(String :: unicode:chardata()) -> ok; (Report :: report()) -> ok.

  -doc """
  Create a error log event.
  """.
  -spec error(String :: unicode:chardata(), Metadata :: metadata()) -> ok; (Report :: report(), Metadata :: metadata()) -> ok; (Format :: io:format(), Args :: [term()]) -> ok; (Fun :: msg_fun(), FunArgs :: term()) -> ok.

  -doc """
  Equivalent to log(error, FormatOrFun, Args, Metadata).
  """.
  -spec error(Format :: io:format(), Args :: [term()], Metadata :: metadata()) -> ok; (Fun :: msg_fun(), FunArgs :: term(), Metadata :: metadata()) -> ok.

  -doc """
  Convert a log message on report form to {Format, Args}. This is the default report callback used by logger_formatter when no custom report callback is found. See section Log Message in the Kernel User's Guide for information about report callbacks and valid forms of log messages.
  Types: `Report :: report(), FormatArgs :: {io:format(), [term()]}`.
  """.
  -spec format_report(Report) -> FormatArgs.

  -doc """
  Look up all current Logger configuration, including primary, handler, and proxy configuration, and module level settings.
  """.
  -spec get_config() -> #{primary => primary_config(), handlers => [logger_handler:config()], proxy => olp_config(), module_levels => [{module(), level() | all | none}]}.

  -doc """
  Look up the current configuration for all handlers.
  Types: `Config :: logger_handler:config()`.
  """.
  -spec get_handler_config() -> [Config].

  -doc """
  Look up the current configuration for the given handler.
  Types: `HandlerId :: logger_handler:id(), Config :: logger_handler:config()`.
  """.
  -spec get_handler_config(HandlerId) -> {ok, Config} | {error, term()}.

  -doc """
  Look up the identities for all installed handlers.
  Types: `HandlerId :: logger_handler:id()`.
  """.
  -spec get_handler_ids() -> [HandlerId].

  -doc """
  Look up all current module levels. Returns a list containing one {Module,Level} element for each module for which the module level was previously set with set_module_level/2.
  Types: `Module :: module(), Level :: level() | all | none`.
  """.
  -spec get_module_level() -> [{Module, Level}].

  -doc """
  Look up the current level for the given modules. Returns a list containing one {Module,Level} element for each of the given modules for which the module level was previously set with set_module_level/2.
  Types: `Modules :: [Module] | Module, Module :: module(), Level :: level() | all | none`.
  """.
  -spec get_module_level(Modules) -> [{Module, Level}].

  -doc """
  Look up the current primary configuration for Logger.
  Types: `Config :: primary_config()`.
  """.
  -spec get_primary_config() -> Config.

  -doc """
  Retrieve data set with set_process_metadata/1 or update_process_metadata/1.
  Types: `Meta :: metadata()`.
  """.
  -spec get_process_metadata() -> Meta | undefined.

  -doc """
  Look up the current configuration for the Logger proxy.
  Types: `Config :: olp_config()`.
  """.
  -spec get_proxy_config() -> Config.

  -doc """
  Pretty print all Logger configuration.
  """.
  -spec i() -> ok.

  -doc """
  Pretty print the Logger configuration.
  Types: `What :: primary | handlers | proxy | modules | logger_handler:id()`.
  """.
  -spec i(What) -> ok.

  -doc """
  Equivalent to info(StringOrReport, #{}).
  """.
  -spec info(String :: unicode:chardata()) -> ok; (Report :: report()) -> ok.

  -doc """
  Create a info log event.
  """.
  -spec info(String :: unicode:chardata(), Metadata :: metadata()) -> ok; (Report :: report(), Metadata :: metadata()) -> ok; (Format :: io:format(), Args :: [term()]) -> ok; (Fun :: msg_fun(), FunArgs :: term()) -> ok.

  -doc """
  Equivalent to log(info, FormatOrFun, Args, Metadata).
  """.
  -spec info(Format :: io:format(), Args :: [term()], Metadata :: metadata()) -> ok; (Fun :: msg_fun(), FunArgs :: term(), Metadata :: metadata()) -> ok.

  -doc """
  Equivalent to log(Level, StringOrReport, #{}).
  """.
  -spec log(Level :: level(), String :: unicode:chardata()) -> ok; (Level :: level(), Report :: report()) -> ok.

  -doc """
  Create a log event at the given log level, with the given message to be logged and metadata.
  """.
  -spec log(Level :: level(), String :: unicode:chardata(), Metadata :: metadata()) -> ok; (Level :: level(), Report :: report(), Metadata :: metadata()) -> ok; (Level :: level(), Format :: io:format(), Args :: [term()]) -> ok; (Level :: level(), Fun :: msg_fun(), FunArgs :: term()) -> ok.

  -doc """
  Create a log event at the given log level, with the given message to be logged and metadata.
  """.
  -spec log(Level :: level(), Format :: io:format(), Args :: [term()], Metadata :: metadata()) -> ok; (Level :: level(), Fun :: msg_fun(), FunArgs :: term(), Metadata :: metadata()) -> ok.

  -doc """
  Equivalent to notice(StringOrReport, #{}).
  """.
  -spec notice(String :: unicode:chardata()) -> ok; (Report :: report()) -> ok.

  -doc """
  Create a notice log event.
  """.
  -spec notice(String :: unicode:chardata(), Metadata :: metadata()) -> ok; (Report :: report(), Metadata :: metadata()) -> ok; (Format :: io:format(), Args :: [term()]) -> ok; (Fun :: msg_fun(), FunArgs :: term()) -> ok.

  -doc """
  Equivalent to log(notice, FormatOrFun, Args, Metadata).
  """.
  -spec notice(Format :: io:format(), Args :: [term()], Metadata :: metadata()) -> ok; (Fun :: msg_fun(), FunArgs :: term(), Metadata :: metadata()) -> ok.

  -doc """
  Reconfigure Logger using updated kernel configuration that was set after kernel application was loaded.
  """.
  -spec reconfigure() -> ok | {error, term()}.

  -doc """
  Remove the handler identified by HandlerId.
  Types: `HandlerId :: logger_handler:id()`.
  """.
  -spec remove_handler(HandlerId) -> ok | {error, term()}.

  -doc """
  Remove the filter identified by FilterId from the handler identified by HandlerId.
  Types: `HandlerId :: logger_handler:id(), FilterId :: filter_id()`.
  """.
  -spec remove_handler_filter(HandlerId, FilterId) -> ok | {error, term()}.

  -doc """
  Remove the primary filter identified by FilterId from Logger.
  Types: `FilterId :: filter_id()`.
  """.
  -spec remove_primary_filter(FilterId) -> ok | {error, term()}.

  -doc """
  Set the log level for all the modules of the specified application.
  Types: `Application :: atom(), Level :: level() | all | none`.
  """.
  -spec set_application_level(Application, Level) -> ok | {error, not_loaded}.

  -doc """
  Set configuration data for the specified handler. This overwrites the current handler configuration.
  Types: `HandlerId :: logger_handler:id(), Config :: logger_handler:config()`.
  """.
  -spec set_handler_config(HandlerId, Config) -> ok | {error, term()}.

  -doc """
  Add or update configuration data for the specified handler. If the given Key already exists, its associated value will be changed to the given value. If it does not exist, it will be added.
  Types: `HandlerId :: logger_handler:id(), Level :: level() | all | none, Return :: ok | {error, term()}; (HandlerId, filter_default, FilterDefault) -> Return when HandlerId :: logger_handler:id(), FilterDefault :: log | stop, Return :: ok | {error, term()}; (HandlerId, filters, Filters) -> Return when HandlerId :: logger_handler:id(), Filters :: [{filter_id(), filter()}], Return :: ok | {error, term()}; (HandlerId, formatter, Formatter) -> Return when HandlerId :: logger_handler:id(), Formatter :: {module(), formatter_config()}, Return :: ok | {error, term()}; (HandlerId, config, Config) -> Return when HandlerId :: logger_handler:id(), Config :: term(), Return :: ok | {error, term()}`.
  """.
  -spec set_handler_config(HandlerId, level, Level) -> Return.

  -doc """
  Set the log level for the specified modules.
  Types: `Modules :: [module()] | module(), Level :: level() | all | none`.
  """.
  -spec set_module_level(Modules, Level) -> ok | {error, term()}.

  -doc """
  Set primary configuration data for Logger. This overwrites the current configuration.
  Types: `Config :: primary_config()`.
  """.
  -spec set_primary_config(Config) -> ok | {error, term()}.

  -doc """
  Add or update primary configuration data for Logger. If the given Key already exists, its associated value will be changed to the given value. If it does not exist, it will be added.
  Types: `Level :: level() | all | none; (filter_default, FilterDefault) -> ok | {error, term()} when FilterDefault :: log | stop; (filters, Filters) -> ok | {error, term()} when Filters :: [{filter_id(), filter()}]; (metadata, Meta) -> ok | {error, term()} when Meta :: metadata()`.
  """.
  -spec set_primary_config(level, Level) -> ok | {error, term()}.

  -doc """
  Set metadata which Logger shall automatically insert in all log events produced on the current process.
  Types: `Meta :: metadata()`.
  """.
  -spec set_process_metadata(Meta) -> ok.

  -doc """
  Set configuration data for the Logger proxy. This overwrites the current proxy configuration. Keys that are not specified in the Config map gets default values.
  Types: `Config :: olp_config()`.
  """.
  -spec set_proxy_config(Config) -> ok | {error, term()}.

  -doc """
  Return a timestamp that can be inserted as the time field in the meta data for a log event. It is produced with os:system_time(microsecond).
  """.
  -spec timestamp() -> timestamp().

  -doc """
  Unset the log level for all the modules of the specified application.
  Types: `Application :: atom()`.
  """.
  -spec unset_application_level(Application) -> ok | {error, {not_loaded, Application}}.

  -doc """
  Remove module specific log settings. After this, the primary log level is used for all modules.
  """.
  -spec unset_module_level() -> ok.

  -doc """
  Remove module specific log settings. After this, the primary log level is used for the specified modules.
  Types: `Modules :: [module()] | module()`.
  """.
  -spec unset_module_level(Modules) -> ok.

  -doc """
  Delete data set with set_process_metadata/1 or update_process_metadata/1.
  """.
  -spec unset_process_metadata() -> ok.

  -doc """
  Update the formatter configuration for the specified handler.
  Types: `HandlerId :: logger_handler:id(), FormatterConfig :: formatter_config()`.
  """.
  -spec update_formatter_config(HandlerId, FormatterConfig) -> ok | {error, term()}.

  -doc """
  Equivalent to update_formatter_config(HandlerId, #{Key => Value}).
  Types: `HandlerId :: logger_handler:id(), Key :: atom(), Value :: term()`.
  """.
  -spec update_formatter_config(HandlerId, Key, Value) -> ok | {error, term()}.

  -doc """
  Update configuration data for the specified handler. This function behaves as if it was implemented as follows:
  Types: `HandlerId :: logger_handler:id(), Config :: logger_handler:config()`.
  """.
  -spec update_handler_config(HandlerId, Config) -> ok | {error, term()}.

  -doc """
  Add or update configuration data for the specified handler. If the given Key already exists, its associated value will be changed to the given value. If it does not exist, it will be added.
  Types: `HandlerId :: logger_handler:id(), Level :: level() | all | none, Return :: ok | {error, term()}; (HandlerId, filter_default, FilterDefault) -> Return when HandlerId :: logger_handler:id(), FilterDefault :: log | stop, Return :: ok | {error, term()}; (HandlerId, filters, Filters) -> Return when HandlerId :: logger_handler:id(), Filters :: [{filter_id(), filter()}], Return :: ok | {error, term()}; (HandlerId, formatter, Formatter) -> Return when HandlerId :: logger_handler:id(), Formatter :: {module(), formatter_config()}, Return :: ok | {error, term()}; (HandlerId, config, Config) -> Return when HandlerId :: logger_handler:id(), Config :: term(), Return :: ok | {error, term()}`.
  """.
  -spec update_handler_config(HandlerId, level, Level) -> Return.

  -doc """
  Update primary configuration data for Logger. This function behaves as if it was implemented as follows:
  Types: `Config :: primary_config()`.
  """.
  -spec update_primary_config(Config) -> ok | {error, term()}.

  -doc """
  Set or update metadata to use when logging from current process
  Types: `Meta :: metadata()`.
  """.
  -spec update_process_metadata(Meta) -> ok.

  -doc """
  Update configuration data for the Logger proxy. This function behaves as if it was implemented as follows:
  Types: `Config :: olp_config()`.
  """.
  -spec update_proxy_config(Config) -> ok | {error, term()}.

  -doc """
  Equivalent to warning(StringOrReport, #{}).
  """.
  -spec warning(String :: unicode:chardata()) -> ok; (Report :: report()) -> ok.

  -doc """
  Create a warning log event.
  """.
  -spec warning(String :: unicode:chardata(), Metadata :: metadata()) -> ok; (Report :: report(), Metadata :: metadata()) -> ok; (Format :: io:format(), Args :: [term()]) -> ok; (Fun :: msg_fun(), FunArgs :: term()) -> ok.

  -doc """
  Equivalent to log(warning, FormatOrFun, Args, Metadata).
  """.
  -spec warning(Format :: io:format(), Args :: [term()], Metadata :: metadata()) -> ok; (Fun :: msg_fun(), FunArgs :: term(), Metadata :: metadata()) -> ok.
