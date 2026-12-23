import log

/**
 * The Log levels in order
 *
 * - None
 * - Debug
 * - Info
 * - Warning
 * - Error
 * - Critical
 *
 * @type enum
 */
var LogLevel

/**
 * Module level declaration of `LogLevel.None`
 */
var None

/**
 * Module level declaration of `LogLevel.Debug`
 */
var Debug

/**
 * Module level declaration of `LogLevel.Info`
 */
var Info

/**
 * Module level declaration of `LogLevel.Warning`
 */
var Warning

/**
 * Module level declaration of `LogLevel.Error`
 */
var Error

/**
 * Module level declaration of `LogLevel.Critical`
 */
var Critical

/**
 * Returns the name of a log level as a string.
 *
 * @param [[log.LogLevel]] level
 * @returns string
 */
def get_level_name(level) {}

/**
 * The Transport class acts as the base class for log transports and handle the actual
 * logging of the specified log records.
 */
class Transport {

  /**
   * Sets the threshold level for this transport to handle. Logging messages which are
   * less severe than level will be ignored. Unless overriden by the transport
   * implementation, when a handler is created, the level is set to [[log.None]] (which
   * causes all messages to be processed).
   *
   * @param [[log.LogLevel]] level
   * @returns self
   */
  set_level(level) {}

  /**
   * The threshold level of this transport. The default level is [[log.LogLevel.None]].
   *
   * @returns [[log.LogLevel]]
   */
  get_level() {}

  /**
   * Sets the maximum threshold level for this transport to handle. Logging
   * messages which are more severe than level will be ignored. Unless
   * overriden by the transport implementation, when a handler is created, the
   * maximum level is set to [[log.Critical]] (which causes all messages to be
   * processed).
   *
   * @param [[log.LogLevel]] level
   * @returns self
   */
  set_max_level(level) {}

  /**
   * The maximum threshold level of this transport. The default maximum level is
   * [[log.Critical]].
   *
   * @returns [[log.LogLevel]]
   */
  get_max_level() {}

  /**
   * Sets the name of the current transport.
   *
   * @param string name
   * @returns self
   */
  set_name(name) {}

  /**
   * Retuns the name of the current transport. By default, name will be equal to the
   * name of the directory containig the root file.
   *
   * @returns string
   */
  get_name() {}

  /**
   * Sets the time formatting string used by the transport when
   * [[log.Transport.show_time]] is set to true.
   *
   * @param string format
   * @returns self
   */
  set_time_format(format) {}

  /**
   * Returns the time formatting string used by the current transport. The default
   * value is `c`.
   *
   * @returns string
   */
  get_time_format() {}

  /**
   * Enable or disable showing transport names in the logs based on the passed
   * boolean value.
   *
   * @param bool show
   * @returns self
   */
  show_name(show) {}

  /**
   * Enables or disables showing logging time in the logs based on the passed boolean
   * value.
   *
   * @param bool show
   * @returns self
   */
  show_time(show) {}

  /**
   * Enable or disable showing transport log level in the logs based on the passed
   * boolean value.
   *
   * @param bool show
   * @returns self
   */
  show_level(show) {}

  /**
   * Sets a formatter function that overrides a transports `format()` function.
   *
   * The formatter function is a function that when it is set overrides the transports
   * default format method and must MUST have the contract
   * `def my_function(records, level, transport)`. The `transport` parameter here is
   * the instance of the current transport. See [[log.Transport.format]] for what
   * `records`, and `level` means.
   *
   * @param function formatter
   * @returns self
   */
  set_formatter(formatter) {}

  /**
   * Returns the format method override that has been set for the current transport or
   * `nil` if none has been set.
   *
   * @returns function?
   */
  get_formatter() {}

  /**
   * Returns a boolean value which indicates if a message of severity *level* can be
   * processed by this transport.
   *
   * @param [[log.LogLeven]] level
   * @returns bool
   */
  can_log(level) {}

  /**
   * Enables and starts processing of logs by the current transport.
   *
   * @returns self
   */
  enable() {}

  /**
   * Disables and stops the current transport from processing further logs.
   *
   * @returns self
   */
  disable() {}

  /**
   * Formats the log records for the current level for writing to the transport's
   * stream. The default implementation of this method is exactly as seen when using
   * the [[log.default_transport]] which logs to the console. The method
   * should be overriden by subclasses to get a custom formatting.
   *
   * > __IMPORTANT!__
   * >
   * > The result of this function will be passed into the [[log.Transport.write()]]
   * > function so transport implementations *MUST* ensure to expect the same type as
   * > is returned from this function in the [[log.Transport.write()]] function message
   * > parameter.
   *
   * Transport implementations should be aware of the following available private
   * fields in the transport class:
   *
   * - _[[log.LogLevel]]_ `self._level`
   * - _string_ `self._log_name`
   * - _bool_ `self._show_name`
   * - _bool_ `self._show_time`
   * - _bool_ `self._show_level`
   *
   * @params {list[any]} records
   * @param [[log.LogLevel]] level
   * @returns any
   */
  format(records, level) {}

  /**
   * Do whatever it takes to actually log the specified logging record. This method is
   * intended to be implemented by subclasses and so raises an *Exception* if called
   * directly from `Transport`.
   *
   * @param any message
   * @param [[log.LogLevel]] level
   * @raises Exception
   */
  write(message, level) {}

  /**
   * Ensure all logging output has been flushed to the target stream. This default version
   * does nothing and is intended to be implemented by subclasses.
   */
  flush() {}

  /**
   * Tidy up any resources used by the transport. This default version does no output but
   * removes the handler from an internal list of handlers. Subclasses should ensure that
   * this gets called from overridden close() methods.
   */
  close() {}

}

/**
 * ConsoleTransport is a log transport that facilitates sending log streams to the console.
 */
class ConsoleTransport < Transport {

  /**
   * Import `log` and use `instance.write(message, level)`.
   */
  write(message, level) {}

  /**
   * Import `log` and use `instance.flush()`.
   */
  flush() {}

}

/**
 * FileTransport is a log transport that facilitates sending log streams to an on-disk file.
 */
class FileTransport < Transport {

  /**
   * Returns a new instance of FileTransport and opens a file handle to the the file
   * specified in the path.
   *
   * @param string path
   * @constructor
   */
  FileTransport(path) {}

  /**
   * Import `log` and use `instance.write(message, level)`.
   */
  write(message, level) {}

  /**
   * Import `log` and use `instance.flush()`.
   */
  flush() {}

  /**
   * Import `log` and use `instance.close()`.
   */
  close() {}

}

/**
 * Sets the threshold level for the default transport to handle.
 *
 * @param [[log.LogLevel]] level
 * @returns default_transport
 */
def set_level(level) {}

/**
 * Sets the name of the default transport.
 *
 * @param string name
 * @returns default_transport
 */
def set_name(name) {}

/**
 * Adds a new transport service to the list of registered transports. If the transport
 * has been previously added, this function will do nothing.
 *
 * @param [[log.Transport]] transport
 */
def add_transport(transport) {}

/**
 * Removes the given transport service from the list of registered transports.
 *
 * @param [[log.Transport]] transport
 */
def remove_transport(transport) {}

/**
 * Returns the instance [[log.ConsoleTransport]] which is used as the default transport
 * by the module.
 *
 * @returns [[log.ConsoleTransport]]
 */
def default_transport() {}

/**
 * Logs a message with level [[log.None]] on all registered transports.
 *
 * The format of the output log is dependent on the specific transport service as well
 * as limitations on the nature and type of arguments that is passed to the function.
 *
 * @params any...
 * @default
 */
def log(...) {}

/**
 * Logs a message with level [[log.Info]] on all registered transports. The arguments and
 * limitations as same as in [[log.log()]].
 *
 * @params any...
 */
def info(...) {}

/**
 * Logs a message with level [[log.Debug]] on all registered transports. The arguments and
 * limitations as same as in [[log.log()]].
 *
 * @params any...
 */
def debug(...) {}

/**
 * Logs a message with level [[log.Warning]] on all registered transports. The arguments and
 * limitations as same as in [[log.log()]].
 *
 * @params any...
 */
def warn(...) {}

/**
 * Logs a message with level [[log.Error]] on all registered transports. The arguments and
 * limitations as same as in [[log.log()]].
 *
 * @params any...
 */
def error(...) {}

/**
 * Logs a message with level [[log.Critical]] on all registered transports. The arguments and
 * limitations as same as in [[log.log()]].
 *
 * @params any...
 */
def critical(...) {}

/**
 * Logs a message with level [[log.Error]] on all registered transports along with an exception
 * message and stacktrace. The arguments and limitations as same as in [[log.log()]].
 *
 * @param Exception ex
 * @param any? message
 */
def exception(ex, message) {}
