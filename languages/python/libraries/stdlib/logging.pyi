"""
Logging package for Python. Based on PEP 282 and comments thereto in comp.lang.python.
"""

raiseExceptions: bool
"""
Used to see if exceptions during handling should be propagated.
"""

logThreads: bool
"""
Access `logging.logThreads` as a `bool` value after importing `logging`.
"""

logMultiprocessing: bool
"""
Access `logging.logMultiprocessing` as a `bool` value after importing `logging`.
"""

logProcesses: bool
"""
Access `logging.logProcesses` as a `bool` value after importing `logging`.
"""

def currentframe() -> FrameType:
  """
  Currentframe using `logging`. The result is returned as `FrameType`.
  """
  ...

class Filterer:
  """
  A base class for loggers and handlers which allows them to share common code.
  """

  filters: list[_FilterType]
  """
  Read `value.filters` on a `Filterer` instance. The annotated type is `list[_FilterType]`.
  """

  def addFilter(self, filter: _FilterType) -> None:
    """
    Add the specified filter to this handler.
    """
    ...

  def removeFilter(self, filter: _FilterType) -> None:
    """
    Remove the specified filter from this handler.
    """
    ...

  def filter(self, record: LogRecord) -> bool | LogRecord:
    """
    Determine if a record is loggable by consulting all the filters.
    """
    ...

  def filter(self, record: LogRecord) -> bool:
    """
    Determine if a record is loggable by consulting all the filters.
    """
    ...

class Manager:
  """
  There is [under normal circumstances] just one Manager instance, which holds the hierarchy of loggers.
  """

  root: RootLogger
  """
  Read `value.root` on a `Manager` instance. The annotated type is `RootLogger`.
  """

  disable: int
  """
  Read `value.disable` on a `Manager` instance. The annotated type is `int`.
  """

  emittedNoHandlerWarning: bool
  """
  Read `value.emittedNoHandlerWarning` on a `Manager` instance. The annotated type is `bool`.
  """

  loggerDict: dict[str, Logger | PlaceHolder]
  """
  Read `value.loggerDict` on a `Manager` instance. The annotated type is `dict[str, Logger | PlaceHolder]`.
  """

  loggerClass: type[Logger] | None
  """
  Read `value.loggerClass` on a `Manager` instance. Handle `None` before using the value.
  """

  logRecordFactory: Callable[..., LogRecord] | None
  """
  Read `value.logRecordFactory` on a `Manager` instance. Handle `None` before using the value.
  """

  def getLogger(self, name: str) -> Logger:
    """
    Get a logger with the specified name (channel name), creating it if it doesn't yet exist. This name is a dot-separated hierarchical name, such as "a", "a.b", "a.b.c" or similar.
    """
    ...

  def setLoggerClass(self, klass: type[Logger]) -> None:
    """
    Set the class to be used when instantiating a logger with this Manager.
    """
    ...

  def setLogRecordFactory(self, factory: Callable[..., LogRecord]) -> None:
    """
    Set the factory to be used when instantiating a log record with this Manager.
    """
    ...

class Logger(Filterer):
  """
  Instances of the Logger class represent a single logging channel. A "logging channel" indicates an area of an application. Exactly how an "area" is defined is up to the application developer. Since an application can have any number of areas, logging channels are identified by a unique string. Application areas can be nested (e.g.
  """

  name: str
  """
  This is the logger's name, and is the value that was passed to `getLogger` to obtain the logger.
  """

  level: int
  """
  The threshold of this logger, as set by the `setLevel` method.
  """

  parent: Logger | None
  """
  The parent logger of this logger. It may change based on later instantiation of loggers which are higher up in the namespace hierarchy.
  """

  propagate: bool
  """
  If this attribute evaluates to true, events logged to this logger will be passed to the handlers of higher level (ancestor) loggers, in addition to any handlers attached to this logger. Messages are passed directly to the ancestor loggers' handlers - neither the level nor filters of the ancestor loggers in question are considered.
  """

  handlers: list[Handler]
  """
  The list of handlers directly attached to this logger instance.
  """

  disabled: bool
  """
  This attribute disables handling of any events. It is set to `False` in the initializer, and only changed by logging configuration code.
  """

  root: ClassVar[RootLogger]
  """
  Class attribute. Access it on the class with `logging.Logger.root`.
  """

  manager: Manager
  """
  Read `value.manager` on a `Logger` instance. The annotated type is `Manager`.
  """

  def setLevel(self, level: _Level) -> None:
    """
    Set the logging level of this logger. level must be an int or a str.
    """
    ...

  def isEnabledFor(self, level: int) -> bool:
    """
    Is this logger enabled for level 'level'?
    """
    ...

  def getEffectiveLevel(self) -> int:
    """
    Get the effective level for this logger.
    """
    ...

  def getChild(self, suffix: str) -> Logger:
    """
    Get a logger which is a descendant to this one.
    """
    ...

  def getChildren(self) -> set[Logger]:
    """
    Returns a set of loggers which are immediate children of this logger. So for example `logging.getLogger().getChildren()` might return a set containing loggers named `foo` and `bar`, but a logger named `foo.bar` wouldn't be included in the set. Likewise, `logging.getLogger('foo').getChildren()` might return a set including a logger named `foo.bar`, but it wouldn't include one named `foo.bar.baz`.
    """
    ...

  def debug(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
    """
    Log 'msg % args' with severity 'DEBUG'.
    """
    ...

  def info(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
    """
    Log 'msg % args' with severity 'INFO'.
    """
    ...

  def warning(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
    """
    Log 'msg % args' with severity 'WARNING'.
    """
    ...

  def warn(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
    """
    Warn using `Logger`. Supply `msg`, `exc_info` and `stack_info` to select the input.
    """
    ...

  def error(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
    """
    Log 'msg % args' with severity 'ERROR'.
    """
    ...

  def exception(self, msg: object, *args: object, exc_info: _ExcInfoType=True, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
    """
    Convenience method for logging an ERROR with exception information.
    """
    ...

  def critical(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
    """
    Log 'msg % args' with severity 'CRITICAL'.
    """
    ...

  def log(self, level: int, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
    """
    Log 'msg % args' with the integer severity 'level'.
    """
    ...

  fatal: critical
  """
  Declared as `fatal = critical`.
  """

  def addHandler(self, hdlr: Handler) -> None:
    """
    Add the specified handler to this logger.
    """
    ...

  def removeHandler(self, hdlr: Handler) -> None:
    """
    Remove the specified handler from this logger.
    """
    ...

  def findCaller(self, stack_info: bool=False, stacklevel: int=1) -> tuple[str, int, str, str | None]:
    """
    Find the stack frame of the caller so that we can note the source file name, line number and function name.
    """
    ...

  def handle(self, record: LogRecord) -> None:
    """
    Call the handlers for the specified record.
    """
    ...

  def makeRecord(self, name: str, level: int, fn: str, lno: int, msg: object, args: _ArgsType, exc_info: _SysExcInfoType | None, func: str | None=None, extra: Mapping[str, object] | None=None, sinfo: str | None=None) -> LogRecord:
    """
    A factory method which can be overridden in subclasses to create specialized LogRecords.
    """
    ...

  def hasHandlers(self) -> bool:
    """
    See if this logger has any handlers configured.
    """
    ...

  def callHandlers(self, record: LogRecord) -> None:
    """
    Pass a record to all relevant handlers.
    """
    ...

CRITICAL: int
"""
Declared as `CRITICAL = 50`. Use the symbolic name because values can differ between platforms or releases.
"""

FATAL: CRITICAL
"""
Declared as `FATAL = CRITICAL`. Use the symbolic name because values can differ between platforms or releases.
"""

ERROR: int
"""
Declared as `ERROR = 40`. Use the symbolic name because values can differ between platforms or releases.
"""

WARNING: int
"""
Declared as `WARNING = 30`. Use the symbolic name because values can differ between platforms or releases.
"""

WARN: WARNING
"""
Declared as `WARN = WARNING`. Use the symbolic name because values can differ between platforms or releases.
"""

INFO: int
"""
Declared as `INFO = 20`. Use the symbolic name because values can differ between platforms or releases.
"""

DEBUG: int
"""
Declared as `DEBUG = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

NOTSET: int
"""
Declared as `NOTSET = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

class Handler(Filterer):
  """
  Handler instances dispatch logging events to specific destinations.
  """

  level: int
  """
  Read `value.level` on a `Handler` instance. The annotated type is `int`.
  """

  formatter: Formatter | None
  """
  Read `value.formatter` on a `Handler` instance. Handle `None` before using the value.
  """

  lock: threading.Lock | None
  """
  Read `value.lock` on a `Handler` instance. Handle `None` before using the value.
  """

  name: str | None
  """
  Read `value.name` on a `Handler` instance. Handle `None` before using the value.
  """

  def get_name(self) -> str:
    """
    Returns `self._name`.
    """
    ...

  def set_name(self, name: str) -> None:
    """
    Set name for `Handler`.
    """
    ...

  def createLock(self) -> None:
    """
    Acquire a thread lock for serializing access to the underlying I/O.
    """
    ...

  def acquire(self) -> None:
    """
    Acquire the I/O thread lock.
    """
    ...

  def release(self) -> None:
    """
    Release the I/O thread lock.
    """
    ...

  def setLevel(self, level: _Level) -> None:
    """
    Set the logging level of this handler. level must be an int or a str.
    """
    ...

  def setFormatter(self, fmt: Formatter | None) -> None:
    """
    Set the formatter for this handler.
    """
    ...

  def flush(self) -> None:
    """
    Ensure all logging output has been flushed.
    """
    ...

  def close(self) -> None:
    """
    Tidy up any resources used by the handler.
    """
    ...

  def handle(self, record: LogRecord) -> bool:
    """
    Conditionally emit the specified logging record.
    """
    ...

  def handleError(self, record: LogRecord) -> None:
    """
    Handle errors which occur during an emit() call.
    """
    ...

  def format(self, record: LogRecord) -> str:
    """
    Format the specified record.
    """
    ...

  def emit(self, record: LogRecord) -> None:
    """
    Do whatever it takes to actually log the specified logging record.
    """
    ...

def getHandlerByName(name: str) -> Handler | None:
  """
  Get a handler with the specified *name*, or None if there isn't one with that name.
  """
  ...

def getHandlerNames() -> frozenset[str]:
  """
  Return all known handler names as an immutable set.
  """
  ...

class Formatter:
  """
  Formatter instances are used to convert a LogRecord to text.
  """

  converter: Callable[[float | None], struct_time]
  """
  Read `value.converter` on a `Formatter` instance. Handle `None` before using the value.
  """

  datefmt: str | None
  """
  Read `value.datefmt` on a `Formatter` instance. Handle `None` before using the value.
  """

  default_time_format: str
  """
  Read `value.default_time_format` on a `Formatter` instance. The annotated type is `str`.
  """

  default_msec_format: str | None
  """
  Read `value.default_msec_format` on a `Formatter` instance. Handle `None` before using the value.
  """

  def format(self, record: LogRecord) -> str:
    """
    Format the specified record as text.
    """
    ...

  def formatTime(self, record: LogRecord, datefmt: str | None=None) -> str:
    """
    Return the creation time of the specified LogRecord as formatted text.
    """
    ...

  def formatException(self, ei: _SysExcInfoType) -> str:
    """
    Format and return the specified exception information as a string.
    """
    ...

  def formatMessage(self, record: LogRecord) -> str:
    """
    Returns `self._style.format(record)`.
    """
    ...

  def formatStack(self, stack_info: str) -> str:
    """
    This method is provided as an extension point for specialized formatting of stack information.
    """
    ...

  def usesTime(self) -> bool:
    """
    Check if the format uses the creation time of the record.
    """
    ...

class BufferingFormatter:
  """
  A formatter suitable for formatting a number of records.
  """

  linefmt: Formatter
  """
  Read `value.linefmt` on a `BufferingFormatter` instance. The annotated type is `Formatter`.
  """

  def formatHeader(self, records: Sequence[LogRecord]) -> str:
    """
    Return the header string for the specified records.
    """
    ...

  def formatFooter(self, records: Sequence[LogRecord]) -> str:
    """
    Return the footer string for the specified records.
    """
    ...

  def format(self, records: Sequence[LogRecord]) -> str:
    """
    Format the specified records and return the result as a string.
    """
    ...

class Filter:
  """
  Filter instances are used to perform arbitrary filtering of LogRecords.
  """

  name: str
  """
  Read `value.name` on a `Filter` instance. The annotated type is `str`.
  """

  nlen: int
  """
  Read `value.nlen` on a `Filter` instance. The annotated type is `int`.
  """

  def filter(self, record: LogRecord) -> bool | LogRecord:
    """
    Determine if the specified record is to be logged.
    """
    ...

  def filter(self, record: LogRecord) -> bool:
    """
    Determine if the specified record is to be logged.
    """
    ...

class LogRecord:
  """
  A LogRecord instance represents an event being logged.
  """

  args: _ArgsType | None
  """
  Read `value.args` on a `LogRecord` instance. Handle `None` before using the value.
  """

  asctime: str
  """
  Read `value.asctime` on a `LogRecord` instance. The annotated type is `str`.
  """

  created: float
  """
  Read `value.created` on a `LogRecord` instance. The annotated type is `float`.
  """

  exc_info: _SysExcInfoType | None
  """
  Read `value.exc_info` on a `LogRecord` instance. Handle `None` before using the value.
  """

  exc_text: str | None
  """
  Read `value.exc_text` on a `LogRecord` instance. Handle `None` before using the value.
  """

  filename: str
  """
  Read `value.filename` on a `LogRecord` instance. The annotated type is `str`.
  """

  funcName: str
  """
  Read `value.funcName` on a `LogRecord` instance. The annotated type is `str`.
  """

  levelname: str
  """
  Read `value.levelname` on a `LogRecord` instance. The annotated type is `str`.
  """

  levelno: int
  """
  Read `value.levelno` on a `LogRecord` instance. The annotated type is `int`.
  """

  lineno: int
  """
  Read `value.lineno` on a `LogRecord` instance. The annotated type is `int`.
  """

  module: str
  """
  Read `value.module` on a `LogRecord` instance. The annotated type is `str`.
  """

  msecs: float
  """
  Read `value.msecs` on a `LogRecord` instance. The annotated type is `float`.
  """

  message: str
  """
  Read `value.message` on a `LogRecord` instance. The annotated type is `str`.
  """

  msg: str | Any
  """
  Read `value.msg` on a `LogRecord` instance. The annotated type is `str | Any`.
  """

  name: str
  """
  Read `value.name` on a `LogRecord` instance. The annotated type is `str`.
  """

  pathname: str
  """
  Read `value.pathname` on a `LogRecord` instance. The annotated type is `str`.
  """

  process: int | None
  """
  Read `value.process` on a `LogRecord` instance. Handle `None` before using the value.
  """

  processName: str | None
  """
  Read `value.processName` on a `LogRecord` instance. Handle `None` before using the value.
  """

  relativeCreated: float
  """
  Read `value.relativeCreated` on a `LogRecord` instance. The annotated type is `float`.
  """

  stack_info: str | None
  """
  Read `value.stack_info` on a `LogRecord` instance. Handle `None` before using the value.
  """

  thread: int | None
  """
  Read `value.thread` on a `LogRecord` instance. Handle `None` before using the value.
  """

  threadName: str | None
  """
  Read `value.threadName` on a `LogRecord` instance. Handle `None` before using the value.
  """

  taskName: str | None
  """
  Read `value.taskName` on a `LogRecord` instance. Handle `None` before using the value.
  """

  def getMessage(self) -> str:
    """
    Return the message for this LogRecord.
    """
    ...

class LoggerAdapter:
  """
  An adapter for loggers which makes it easier to specify contextual information in logging output.
  """

  logger: _L
  """
  Read `value.logger` on a `LoggerAdapter` instance. The annotated type is `_L`.
  """

  manager: Manager
  """
  Delegates to the underlying `!manager` on *logger*.
  """

  extra: Mapping[str, object] | None
  """
  Read `value.extra` on a `LoggerAdapter` instance. Handle `None` before using the value.
  """

  merge_extra: bool
  """
  Read `value.merge_extra` on a `LoggerAdapter` instance. The annotated type is `bool`.
  """

  def process(self, msg: Any, kwargs: MutableMapping[str, Any]) -> tuple[Any, MutableMapping[str, Any]]:
    """
    Process the logging message and keyword arguments passed in to a logging call to insert contextual information. You can either manipulate the message itself, the keyword args or both. Return the message and kwargs modified (or not) to suit your needs.
    """
    ...

  def debug(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None, **kwargs: object) -> None:
    """
    Delegate a debug call to the underlying logger.
    """
    ...

  def info(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None, **kwargs: object) -> None:
    """
    Delegate an info call to the underlying logger.
    """
    ...

  def warning(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None, **kwargs: object) -> None:
    """
    Delegate a warning call to the underlying logger.
    """
    ...

  def warn(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None, **kwargs: object) -> None:
    """
    Warn using `LoggerAdapter`. Supply `msg`, `exc_info` and `stack_info` to select the input.
    """
    ...

  def error(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None, **kwargs: object) -> None:
    """
    Delegate an error call to the underlying logger.
    """
    ...

  def exception(self, msg: object, *args: object, exc_info: _ExcInfoType=True, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None, **kwargs: object) -> None:
    """
    Delegate an exception call to the underlying logger.
    """
    ...

  def critical(self, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None, **kwargs: object) -> None:
    """
    Delegate a critical call to the underlying logger.
    """
    ...

  def log(self, level: int, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None, **kwargs: object) -> None:
    """
    Delegate a log call to the underlying logger, after adding contextual information from this adapter instance.
    """
    ...

  def isEnabledFor(self, level: int) -> bool:
    """
    Is this logger enabled for level 'level'?
    """
    ...

  def getEffectiveLevel(self) -> int:
    """
    Get the effective level for the underlying logger.
    """
    ...

  def setLevel(self, level: _Level) -> None:
    """
    Set the specified level on the underlying logger.
    """
    ...

  def hasHandlers(self) -> bool:
    """
    See if the underlying logger has any handlers.
    """
    ...

  name: str
  """
  Returns `self.logger.name`.
  """

def getLogger(name: str | None=None) -> Logger:
  """
  Return a logger with the specified name, creating it if necessary.
  """
  ...

def getLoggerClass() -> type[Logger]:
  """
  Return the class to be used when instantiating a logger.
  """
  ...

def getLogRecordFactory() -> Callable[..., LogRecord]:
  """
  Return the factory to be used when instantiating a log record.
  """
  ...

def debug(msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
  """
  Log a message with severity 'DEBUG' on the root logger. If the logger has no handlers, call basicConfig() to add a console handler with a pre-defined format.
  """
  ...

def info(msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
  """
  Log a message with severity 'INFO' on the root logger. If the logger has no handlers, call basicConfig() to add a console handler with a pre-defined format.
  """
  ...

def warning(msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
  """
  Log a message with severity 'WARNING' on the root logger. If the logger has no handlers, call basicConfig() to add a console handler with a pre-defined format.
  """
  ...

def warn(msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
  """
  Warn using `logging`. Supply `msg`, `exc_info` and `stack_info` to select the input.
  """
  ...

def error(msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
  """
  Log a message with severity 'ERROR' on the root logger. If the logger has no handlers, call basicConfig() to add a console handler with a pre-defined format.
  """
  ...

def critical(msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
  """
  Log a message with severity 'CRITICAL' on the root logger. If the logger has no handlers, call basicConfig() to add a console handler with a pre-defined format.
  """
  ...

def exception(msg: object, *args: object, exc_info: _ExcInfoType=True, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
  """
  Log a message with severity 'ERROR' on the root logger, with exception information. If the logger has no handlers, basicConfig() is called to add a console handler with a pre-defined format.
  """
  ...

def log(level: int, msg: object, *args: object, exc_info: _ExcInfoType=None, stack_info: bool=False, stacklevel: int=1, extra: Mapping[str, object] | None=None) -> None:
  """
  Log 'msg % args' with the integer severity 'level' on the root logger. If the logger has no handlers, call basicConfig() to add a console handler with a pre-defined format.
  """
  ...

fatal: critical
"""
Declared as `fatal = critical`.
"""

def disable(level: int=50) -> None:
  """
  Disable all logging calls of severity 'level' and below.
  """
  ...

def addLevelName(level: int, levelName: str) -> None:
  """
  Associate 'levelName' with 'level'.
  """
  ...

def getLevelName(level: int) -> str:
  """
  Return the textual or numeric representation of logging level 'level'.
  """
  ...

def getLevelName(level: str) -> Any:
  """
  Return the textual or numeric representation of logging level 'level'.
  """
  ...

def getLevelNamesMapping() -> dict[str, int]:
  """
  Returns a mapping from level names to their corresponding logging levels. For example, the string "CRITICAL" maps to `CRITICAL`. The returned mapping is copied from an internal mapping on each call to this function.
  """
  ...

def makeLogRecord(dict: Mapping[str, object]) -> LogRecord:
  """
  Make a LogRecord whose attributes are defined by the specified dictionary, This function is useful for converting a logging event received over a socket connection (which is sent as a dictionary) into a LogRecord instance.
  """
  ...

def basicConfig(*, format: str=..., datefmt: str | None=None, style: _FormatStyle='%', level: _Level | None=None, handlers: Iterable[Handler], force: bool | None=False) -> None:
  """
  Do basic configuration for the logging system.
  """
  ...

def basicConfig(*, filename: StrPath | None, filemode: str='a', format: str=..., datefmt: str | None=None, style: _FormatStyle='%', level: _Level | None=None, handlers: None=None, force: bool | None=False, encoding: str | None=None, errors: str | None='backslashreplace') -> None:
  """
  Do basic configuration for the logging system.
  """
  ...

def basicConfig(*, format: str=..., datefmt: str | None=None, style: _FormatStyle='%', level: _Level | None=None, stream: SupportsWrite[str] | None=None, handlers: None=None, force: bool | None=False) -> None:
  """
  Do basic configuration for the logging system.
  """
  ...

def shutdown(handlerList: Sequence[Any]=...) -> None:
  """
  Perform any cleanup actions in the logging system (e.g. flushing buffers).
  """
  ...

def setLoggerClass(klass: type[Logger]) -> None:
  """
  Set the class to be used when instantiating a logger. The class should define __init__() such that only a name argument is required, and the __init__() should call Logger.__init__()
  """
  ...

def captureWarnings(capture: bool) -> None:
  """
  If capture is true, redirect all warnings to the logging package. If capture is False, ensure that warnings are not redirected to logging but to their original destinations.
  """
  ...

def setLogRecordFactory(factory: Callable[..., LogRecord]) -> None:
  """
  Set the factory to be used when instantiating a log record.
  """
  ...

lastResort: Handler | None
"""
A "handler of last resort" is available through this attribute. This is a `StreamHandler` writing to `sys.stderr` with a level of `WARNING`, and is used to handle logging events in the absence of any logging configuration. The end result is to just print the message to `sys.stderr`. This replaces the earlier error message saying that "no handlers could be found for logger XYZ". If you need the earlier behaviour for some reason, `lastResort` can be set to `None`.
"""

class StreamHandler(Handler):
  """
  A handler class which writes logging records, appropriately formatted, to a stream. Note that this class does not close the stream, as sys.stdout or sys.stderr may be used.
  """

  stream: _StreamT
  """
  Read `value.stream` on a `StreamHandler` instance. The annotated type is `_StreamT`.
  """

  terminator: str
  """
  Read `value.terminator` on a `StreamHandler` instance. The annotated type is `str`.
  """

  def setStream(self, stream: _StreamT) -> _StreamT | None:
    """
    Sets the StreamHandler's stream to the specified value, if it is different.
    """
    ...

class FileHandler:
  """
  A handler class which writes formatted logging records to disk files.
  """

  baseFilename: str
  """
  Read `value.baseFilename` on a `FileHandler` instance. The annotated type is `str`.
  """

  mode: str
  """
  Read `value.mode` on a `FileHandler` instance. The annotated type is `str`.
  """

  encoding: str | None
  """
  Read `value.encoding` on a `FileHandler` instance. Handle `None` before using the value.
  """

  delay: bool
  """
  Read `value.delay` on a `FileHandler` instance. The annotated type is `bool`.
  """

  errors: str | None
  """
  Read `value.errors` on a `FileHandler` instance. Handle `None` before using the value.
  """

  stream: TextIOWrapper | None
  """
  Read `value.stream` on a `FileHandler` instance. Handle `None` before using the value.
  """

class NullHandler(Handler):
  """
  This handler does nothing. It's intended to be used to avoid the "No handlers could be found for logger XXX" one-off warning. This is important for library code, which may contain code to log events.
  """

class PlaceHolder:
  """
  PlaceHolder instances are used in the Manager logger hierarchy to take the place of nodes for which no loggers have been defined. This class is intended for internal use only and not as part of the public API.
  """

  loggerMap: dict[Logger, None]
  """
  Read `value.loggerMap` on a `PlaceHolder` instance. Handle `None` before using the value.
  """

  def append(self, alogger: Logger) -> None:
    """
    Add the specified logger as a child of this placeholder.
    """
    ...

class RootLogger(Logger):
  """
  A root logger is not that different to any other logger, except that it must have a logging level and there is only one instance of it in the hierarchy.
  """

root: RootLogger
"""
Access `logging.root` as a `RootLogger` value after importing `logging`.
"""

class PercentStyle:
  """
  Represents percent style in `logging`. Use `usesTime`, `validate` and `format` to work with an instance.
  """

  default_format: str
  """
  Read `value.default_format` on a `PercentStyle` instance. The annotated type is `str`.
  """

  asctime_format: str
  """
  Read `value.asctime_format` on a `PercentStyle` instance. The annotated type is `str`.
  """

  asctime_search: str
  """
  Read `value.asctime_search` on a `PercentStyle` instance. The annotated type is `str`.
  """

  validation_pattern: Pattern[str]
  """
  Read `value.validation_pattern` on a `PercentStyle` instance. The annotated type is `Pattern[str]`.
  """

  def usesTime(self) -> bool:
    """
    Returns `self._fmt.find(self.asctime_search) >= 0`.
    """
    ...

  def validate(self) -> None:
    """
    Validate the input format, ensure it matches the correct style
    """
    ...

  def format(self, record: Any) -> str:
    """
    Do formatting for a record - if a formatter is set, use it. Otherwise, use the default formatter for the module.
    """
    ...

class StrFormatStyle(PercentStyle):
  """
  Extends `PercentStyle` for string format style. Refer to it as `logging.StrFormatStyle` in annotations and type checks.
  """

  fmt_spec: Pattern[str]
  """
  Read `value.fmt_spec` on a `StrFormatStyle` instance. The annotated type is `Pattern[str]`.
  """

  field_spec: Pattern[str]
  """
  Read `value.field_spec` on a `StrFormatStyle` instance. The annotated type is `Pattern[str]`.
  """

class StringTemplateStyle(PercentStyle):
  """
  Extends `PercentStyle` for string template style. Refer to it as `logging.StringTemplateStyle` in annotations and type checks.
  """

BASIC_FORMAT: str
"""
Declared as `BASIC_FORMAT = '%(levelname)s:%(name)s:%(message)s'`. Use the symbolic name because values can differ between platforms or releases.
"""
