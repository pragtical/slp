"""
Additional handlers for the logging package for Python. The core package is based on PEP 282 and comments thereto in comp.lang.python.
"""

DEFAULT_TCP_LOGGING_PORT: int
"""
Declared as `DEFAULT_TCP_LOGGING_PORT = 9020`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_UDP_LOGGING_PORT: int
"""
Declared as `DEFAULT_UDP_LOGGING_PORT = 9021`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_HTTP_LOGGING_PORT: int
"""
Declared as `DEFAULT_HTTP_LOGGING_PORT = 9022`. Use the symbolic name because values can differ between platforms or releases.
"""

DEFAULT_SOAP_LOGGING_PORT: int
"""
Declared as `DEFAULT_SOAP_LOGGING_PORT = 9023`. Use the symbolic name because values can differ between platforms or releases.
"""

SYSLOG_UDP_PORT: int
"""
Declared as `SYSLOG_UDP_PORT = 514`. Use the symbolic name because values can differ between platforms or releases.
"""

SYSLOG_TCP_PORT: int
"""
Declared as `SYSLOG_TCP_PORT = 514`. Use the symbolic name because values can differ between platforms or releases.
"""

class WatchedFileHandler(FileHandler):
  """
  A handler for logging to a file, which watches the file to see if it has changed while in use. This can happen because of usage of programs such as newsyslog and logrotate which perform log file rotation. This handler, intended for use under Unix, watches the file to see if it has changed since the last emit.
  """

  dev: int
  """
  Read `value.dev` on a `WatchedFileHandler` instance. The annotated type is `int`.
  """

  ino: int
  """
  Read `value.ino` on a `WatchedFileHandler` instance. The annotated type is `int`.
  """

  def reopenIfNeeded(self) -> None:
    """
    Reopen log file if needed.
    """
    ...

class BaseRotatingHandler(FileHandler):
  """
  Base class for handlers that rotate log files at a certain point. Not meant to be instantiated directly. Instead, use RotatingFileHandler or TimedRotatingFileHandler.
  """

  namer: Callable[[str], str] | None
  """
  If this attribute is set to a callable, the `rotation_filename` method delegates to this callable. The parameters passed to the callable are those passed to `rotation_filename`.
  """

  rotator: Callable[[str, str], None] | None
  """
  If this attribute is set to a callable, the `rotate` method delegates to this callable.  The parameters passed to the callable are those passed to `rotate`.
  """

  def rotation_filename(self, default_name: str) -> str:
    """
    Modify the filename of a log file when rotating.
    """
    ...

  def rotate(self, source: str, dest: str) -> None:
    """
    When rotating, rotate the current log.
    """
    ...

class RotatingFileHandler(BaseRotatingHandler):
  """
  Handler for logging to a set of files, which switches from one file to the next when the current file reaches a certain size.
  """

  maxBytes: int
  """
  Read `value.maxBytes` on a `RotatingFileHandler` instance. The annotated type is `int`.
  """

  backupCount: int
  """
  Read `value.backupCount` on a `RotatingFileHandler` instance. The annotated type is `int`.
  """

  def doRollover(self) -> None:
    """
    Do a rollover, as described in __init__().
    """
    ...

  def shouldRollover(self, record: LogRecord) -> int:
    """
    Determine if rollover should occur.
    """
    ...

class TimedRotatingFileHandler(BaseRotatingHandler):
  """
  Handler for logging to a file, rotating the log file at certain timed intervals.
  """

  when: str
  """
  Read `value.when` on a `TimedRotatingFileHandler` instance. The annotated type is `str`.
  """

  backupCount: int
  """
  Read `value.backupCount` on a `TimedRotatingFileHandler` instance. The annotated type is `int`.
  """

  utc: bool
  """
  Read `value.utc` on a `TimedRotatingFileHandler` instance. The annotated type is `bool`.
  """

  atTime: datetime.time | None
  """
  Read `value.atTime` on a `TimedRotatingFileHandler` instance. Handle `None` before using the value.
  """

  interval: int
  """
  Read `value.interval` on a `TimedRotatingFileHandler` instance. The annotated type is `int`.
  """

  suffix: str
  """
  Read `value.suffix` on a `TimedRotatingFileHandler` instance. The annotated type is `str`.
  """

  dayOfWeek: int
  """
  Read `value.dayOfWeek` on a `TimedRotatingFileHandler` instance. The annotated type is `int`.
  """

  rolloverAt: int
  """
  Read `value.rolloverAt` on a `TimedRotatingFileHandler` instance. The annotated type is `int`.
  """

  extMatch: Pattern[str]
  """
  Read `value.extMatch` on a `TimedRotatingFileHandler` instance. The annotated type is `Pattern[str]`.
  """

  def doRollover(self) -> None:
    """
    do a rollover; in this case, a date/time stamp is appended to the filename when the rollover happens. However, you want the file to be named for the start of the interval, not the current time. If there is a backup count, then we have to get a list of matching filenames, sort them and remove the one with the oldest suffix.
    """
    ...

  def shouldRollover(self, record: LogRecord) -> int:
    """
    Determine if rollover should occur.
    """
    ...

  def computeRollover(self, currentTime: int) -> int:
    """
    Work out the rollover time based on the specified time.
    """
    ...

  def getFilesToDelete(self) -> list[str]:
    """
    Determine the files to delete when rolling over.
    """
    ...

class SocketHandler(Handler):
  """
  A handler class which writes logging records, in pickle format, to a streaming socket. The socket is kept open across logging calls. If the peer resets it, an attempt is made to reconnect on the next call. The pickle which is sent is that of the LogRecord's attribute dictionary (__dict__), so that the receiver does not need to have the logging module installed in order to process the logging event.
  """

  host: str
  """
  Read `value.host` on a `SocketHandler` instance. The annotated type is `str`.
  """

  port: int | None
  """
  Read `value.port` on a `SocketHandler` instance. Handle `None` before using the value.
  """

  address: tuple[str, int] | str
  """
  Read `value.address` on a `SocketHandler` instance. The annotated type is `tuple[str, int] | str`.
  """

  sock: socket | None
  """
  Read `value.sock` on a `SocketHandler` instance. Handle `None` before using the value.
  """

  closeOnError: bool
  """
  Read `value.closeOnError` on a `SocketHandler` instance. The annotated type is `bool`.
  """

  retryTime: float | None
  """
  Read `value.retryTime` on a `SocketHandler` instance. Handle `None` before using the value.
  """

  retryStart: float
  """
  Read `value.retryStart` on a `SocketHandler` instance. The annotated type is `float`.
  """

  retryFactor: float
  """
  Read `value.retryFactor` on a `SocketHandler` instance. The annotated type is `float`.
  """

  retryMax: float
  """
  Read `value.retryMax` on a `SocketHandler` instance. The annotated type is `float`.
  """

  def makeSocket(self, timeout: float=1) -> socket:
    """
    A factory method which allows subclasses to define the precise type of socket they want.
    """
    ...

  def makePickle(self, record: LogRecord) -> bytes:
    """
    Pickles the record in binary format with a length prefix, and returns it ready for transmission across the socket.
    """
    ...

  def send(self, s: ReadableBuffer) -> None:
    """
    Send a pickled string to the socket.
    """
    ...

  def createSocket(self) -> None:
    """
    Try to create a socket, using an exponential backoff with a max retry time. Thanks to Robert Olson for the original patch (SF #815911) which has been slightly refactored.
    """
    ...

class DatagramHandler(SocketHandler):
  """
  A handler class which writes logging records, in pickle format, to a datagram socket. The pickle which is sent is that of the LogRecord's attribute dictionary (__dict__), so that the receiver does not need to have the logging module installed in order to process the logging event.
  """

  def makeSocket(self) -> socket:
    """
    The factory method of SocketHandler is here overridden to create a UDP socket (SOCK_DGRAM).
    """
    ...

class SysLogHandler(Handler):
  """
  A handler class which sends formatted logging records to a syslog server. Based on Sam Rushing's syslog module: http://www.nightmare.com/squirl/python-ext/misc/syslog.py Contributed by Nicolas Untz (after which minor refactoring changes have been made).
  """

  LOG_EMERG: int
  """
  Read `value.LOG_EMERG` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_ALERT: int
  """
  Read `value.LOG_ALERT` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_CRIT: int
  """
  Read `value.LOG_CRIT` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_ERR: int
  """
  Read `value.LOG_ERR` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_WARNING: int
  """
  Read `value.LOG_WARNING` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_NOTICE: int
  """
  Read `value.LOG_NOTICE` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_INFO: int
  """
  Read `value.LOG_INFO` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_DEBUG: int
  """
  Read `value.LOG_DEBUG` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_KERN: int
  """
  Read `value.LOG_KERN` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_USER: int
  """
  Read `value.LOG_USER` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_MAIL: int
  """
  Read `value.LOG_MAIL` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_DAEMON: int
  """
  Read `value.LOG_DAEMON` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_AUTH: int
  """
  Read `value.LOG_AUTH` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_SYSLOG: int
  """
  Read `value.LOG_SYSLOG` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_LPR: int
  """
  Read `value.LOG_LPR` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_NEWS: int
  """
  Read `value.LOG_NEWS` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_UUCP: int
  """
  Read `value.LOG_UUCP` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_CRON: int
  """
  Read `value.LOG_CRON` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_AUTHPRIV: int
  """
  Read `value.LOG_AUTHPRIV` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_FTP: int
  """
  Read `value.LOG_FTP` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_NTP: int
  """
  Read `value.LOG_NTP` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_SECURITY: int
  """
  Read `value.LOG_SECURITY` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_CONSOLE: int
  """
  Read `value.LOG_CONSOLE` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_SOLCRON: int
  """
  Read `value.LOG_SOLCRON` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_LOCAL0: int
  """
  Read `value.LOG_LOCAL0` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_LOCAL1: int
  """
  Read `value.LOG_LOCAL1` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_LOCAL2: int
  """
  Read `value.LOG_LOCAL2` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_LOCAL3: int
  """
  Read `value.LOG_LOCAL3` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_LOCAL4: int
  """
  Read `value.LOG_LOCAL4` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_LOCAL5: int
  """
  Read `value.LOG_LOCAL5` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_LOCAL6: int
  """
  Read `value.LOG_LOCAL6` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  LOG_LOCAL7: int
  """
  Read `value.LOG_LOCAL7` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  address: tuple[str, int] | str
  """
  Read `value.address` on a `SysLogHandler` instance. The annotated type is `tuple[str, int] | str`.
  """

  unixsocket: bool
  """
  Read `value.unixsocket` on a `SysLogHandler` instance. The annotated type is `bool`.
  """

  socktype: SocketKind
  """
  Read `value.socktype` on a `SysLogHandler` instance. The annotated type is `SocketKind`.
  """

  ident: str
  """
  Read `value.ident` on a `SysLogHandler` instance. The annotated type is `str`.
  """

  append_nul: bool
  """
  Read `value.append_nul` on a `SysLogHandler` instance. The annotated type is `bool`.
  """

  facility: int
  """
  Read `value.facility` on a `SysLogHandler` instance. The annotated type is `int`.
  """

  priority_names: ClassVar[dict[str, int]]
  """
  Class attribute. Access it on the class with `logging.handlers.SysLogHandler.priority_names`.
  """

  facility_names: ClassVar[dict[str, int]]
  """
  Class attribute. Access it on the class with `logging.handlers.SysLogHandler.facility_names`.
  """

  priority_map: ClassVar[dict[str, str]]
  """
  Class attribute. Access it on the class with `logging.handlers.SysLogHandler.priority_map`.
  """

  timeout: float | None
  """
  Read `value.timeout` on a `SysLogHandler` instance. Handle `None` before using the value.
  """

  def createSocket(self) -> None:
    """
    Try to create a socket and, if it's not a datagram socket, connect it to the other end. This method is called during handler initialization, but it's not regarded as an error if the other end isn't listening yet --- the method will be called again when emitting an event, if there is no socket at that point.
    """
    ...

  def encodePriority(self, facility: int | str, priority: int | str) -> int:
    """
    Encode the facility and priority. You can pass in strings or integers - if strings are passed, the facility_names and priority_names mapping dictionaries are used to convert them to integers.
    """
    ...

  def mapPriority(self, levelName: str) -> str:
    """
    Map a logging level name to a key in the priority_names map. This is useful in two scenarios: when custom levels are being used, and in the case where you can't do a straightforward mapping by lowercasing the logging level name because of locale- specific issues (see SF #1524081).
    """
    ...

class NTEventLogHandler(Handler):
  """
  A handler class which sends events to the NT Event Log. Adds a registry entry for the specified application name. If no dllname is provided, win32service.pyd (which contains some basic message placeholders) is used. Note that use of these placeholders will make your event logs big, as the entire message source is held in the log.
  """

  def getEventCategory(self, record: LogRecord) -> int:
    """
    Return the event category for the record.
    """
    ...

  def getEventType(self, record: LogRecord) -> int:
    """
    Return the event type for the record.
    """
    ...

  def getMessageID(self, record: LogRecord) -> int:
    """
    Return the message ID for the event record. If you are using your own messages, you could do this by having the msg passed to the logger being an ID rather than a formatting string. Then, in here, you could use a dictionary lookup to get the message ID. This version returns 1, which is the base message ID in win32service.pyd.
    """
    ...

class SMTPHandler(Handler):
  """
  A handler class which sends an SMTP email for each logging event.
  """

  mailhost: str
  """
  Read `value.mailhost` on a `SMTPHandler` instance. The annotated type is `str`.
  """

  mailport: int | None
  """
  Read `value.mailport` on a `SMTPHandler` instance. Handle `None` before using the value.
  """

  username: str | None
  """
  Read `value.username` on a `SMTPHandler` instance. Handle `None` before using the value.
  """

  password: str
  """
  Read `value.password` on a `SMTPHandler` instance. The annotated type is `str`.
  """

  fromaddr: str
  """
  Read `value.fromaddr` on a `SMTPHandler` instance. The annotated type is `str`.
  """

  toaddrs: list[str]
  """
  Read `value.toaddrs` on a `SMTPHandler` instance. The annotated type is `list[str]`.
  """

  subject: str
  """
  Read `value.subject` on a `SMTPHandler` instance. The annotated type is `str`.
  """

  secure: tuple[()] | tuple[str] | tuple[str, str] | None
  """
  Read `value.secure` on a `SMTPHandler` instance. Handle `None` before using the value.
  """

  timeout: float
  """
  Read `value.timeout` on a `SMTPHandler` instance. The annotated type is `float`.
  """

  def getSubject(self, record: LogRecord) -> str:
    """
    Determine the subject for the email.
    """
    ...

class BufferingHandler(Handler):
  """
  A handler class which buffers logging records in memory. Whenever each record is added to the buffer, a check is made to see if the buffer should be flushed. If it should, then flush() is expected to do what's needed.
  """

  capacity: int
  """
  Read `value.capacity` on a `BufferingHandler` instance. The annotated type is `int`.
  """

  buffer: list[LogRecord]
  """
  Read `value.buffer` on a `BufferingHandler` instance. The annotated type is `list[LogRecord]`.
  """

  def shouldFlush(self, record: LogRecord) -> bool:
    """
    Should the handler flush its buffer?
    """
    ...

class MemoryHandler(BufferingHandler):
  """
  A handler class which buffers logging records in memory, periodically flushing them to a target handler. Flushing occurs whenever the buffer is full, or when an event of a certain severity or greater is seen.
  """

  flushLevel: int
  """
  Read `value.flushLevel` on a `MemoryHandler` instance. The annotated type is `int`.
  """

  target: Handler | None
  """
  Read `value.target` on a `MemoryHandler` instance. Handle `None` before using the value.
  """

  flushOnClose: bool
  """
  Read `value.flushOnClose` on a `MemoryHandler` instance. The annotated type is `bool`.
  """

  def setTarget(self, target: Handler | None) -> None:
    """
    Set the target handler for this handler.
    """
    ...

class HTTPHandler(Handler):
  """
  A class which sends records to a web server, using either GET or POST semantics.
  """

  host: str
  """
  Read `value.host` on a `HTTPHandler` instance. The annotated type is `str`.
  """

  url: str
  """
  Read `value.url` on a `HTTPHandler` instance. The annotated type is `str`.
  """

  method: str
  """
  Read `value.method` on a `HTTPHandler` instance. The annotated type is `str`.
  """

  secure: bool
  """
  Read `value.secure` on a `HTTPHandler` instance. The annotated type is `bool`.
  """

  credentials: tuple[str, str] | None
  """
  Read `value.credentials` on a `HTTPHandler` instance. Handle `None` before using the value.
  """

  context: ssl.SSLContext | None
  """
  Read `value.context` on a `HTTPHandler` instance. Handle `None` before using the value.
  """

  def mapLogRecord(self, record: LogRecord) -> dict[str, Any]:
    """
    Default implementation of mapping the log record into a dict that is sent as the CGI data. Overwrite in your class. Contributed by Franz Glasner.
    """
    ...

  def getConnection(self, host: str, secure: bool) -> http.client.HTTPConnection:
    """
    get a HTTP[S]Connection.
    """
    ...

class QueueHandler(Handler):
  """
  This handler sends events to a queue. Typically, it would be used together with a multiprocessing Queue to centralise logging to file in one process (in a multi-process application), so as to avoid file write contention between processes.
  """

  queue: _QueueLike[Any]
  """
  Read `value.queue` on a `QueueHandler` instance. The annotated type is `_QueueLike[Any]`.
  """

  def prepare(self, record: LogRecord) -> Any:
    """
    Prepare a record for queuing. The object returned by this method is enqueued.
    """
    ...

  def enqueue(self, record: LogRecord) -> None:
    """
    Enqueue a record.
    """
    ...

  listener: QueueListener | None
  """
  When created via configuration using `logging.config.dictConfig`, this attribute will contain a `QueueListener` instance for use with this handler. Otherwise, it will be `None`.
  """

class QueueListener:
  """
  This class implements an internal threaded listener which watches for LogRecords being added to a queue, removes them and passes them to a list of handlers for processing.
  """

  handlers: tuple[Handler, ...]
  """
  Read `value.handlers` on a `QueueListener` instance. The annotated type is `tuple[Handler, ...]`.
  """

  respect_handler_level: bool
  """
  Read `value.respect_handler_level` on a `QueueListener` instance. The annotated type is `bool`.
  """

  queue: _QueueLike[Any]
  """
  Read `value.queue` on a `QueueListener` instance. The annotated type is `_QueueLike[Any]`.
  """

  def dequeue(self, block: bool) -> LogRecord:
    """
    Dequeue a record and return it, optionally blocking.
    """
    ...

  def prepare(self, record: LogRecord) -> Any:
    """
    Prepare a record for handling.
    """
    ...

  def start(self) -> None:
    """
    Start the listener.
    """
    ...

  def stop(self) -> None:
    """
    Stop the listener.
    """
    ...

  def enqueue_sentinel(self) -> None:
    """
    This is used to enqueue the sentinel record.
    """
    ...

  def handle(self, record: LogRecord) -> None:
    """
    Handle a record.
    """
    ...
