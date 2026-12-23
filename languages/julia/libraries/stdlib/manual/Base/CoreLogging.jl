using Base.CoreLogging

"""
Severity/verbosity of a log record.
"""
LogLevel(level)::Any

"""
Log a message to logger at level. The logical location at which the message was generated is given by module _module and group; the source location by file and line. id is an arbitrary unique value (typically a Symbol) to be used as a key to identify the log statement when filtering.
"""
handle_message(logger, level, message, _module, group, id, file, line; key1=val1, ...)::Any

"""
Return true when logger accepts a message at level, generated for _module, group and with unique log identifier id.
"""
shouldlog(logger, level, _module, group, id)::Any

"""
Return the minimum enabled level for logger for early filtering. That is, the log level below or equal to which all messages are filtered.
"""
min_enabled_level(logger)::Any

"""
Return true if the logger should catch exceptions which happen during log record construction. By default, messages are caught.
"""
catch_exceptions(logger)::Any

"""
Disable all log messages at log levels equal to or less than level. This is a global setting, intended to make debug logging extremely cheap when disabled. Note that this cannot be used to enable logging that is currently disabled by other mechanisms.
"""
disable_logging(level)::Any

"""
Return the global logger, used to receive messages when no specific logger exists for the current task.
"""
global_logger()::Any

"""
Execute function, directing all log messages to logger.
"""
with_logger(function, logger)::Any

"""
Return the logger for the current task, or the global logger if none is attached to the task.
"""
current_logger()::Any

"""
Logger which disables all messages and produces no output - the logger equivalent of /dev/null.
"""
NullLogger()::Any

"""
Logger with formatting optimized for readability in a text console, for example interactive work with the Julia REPL.
"""
ConsoleLogger([stream,] min_level=Info; meta_formatter=default_metafmt, show_limited=true, right_justify=0)::Any

"""
Simplistic logger for logging all messages with level greater than or equal to min_level to stream. If stream is closed then messages with log level greater or equal to Warn will be logged to stderr and below to stdout.
"""
SimpleLogger([stream,] min_level=Info)::Any
