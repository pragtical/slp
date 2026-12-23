"""
Import `sqlite3.dbapi2` for dbapi2 support. Its public interface includes `enable_shared_cache`, `DateFromTicks`, `TimeFromTicks` and `TimestampFromTicks`.
"""

version: str
"""
Access `sqlite3.dbapi2.version` as a `str` value after importing `sqlite3.dbapi2`.
"""

def enable_shared_cache(enable: int) -> None:
  """
  Enable shared cache for `dbapi2`. For a `dbapi2` instance, call `obj.enable_shared_cache(enable)`.
  """
  ...

paramstyle: str
"""
Declared as `paramstyle = 'qmark'`.
"""

threadsafety: Literal[0, 1, 3]
"""
Access `sqlite3.dbapi2.threadsafety` as a `Literal[0, 1, 3]` value after importing `sqlite3.dbapi2`.
"""

apilevel: str
"""
String constant stating the supported DB-API level. Required by the DB-API. Hard-coded to `"2.0"`.
"""

Date: date
"""
Declared as `Date = date`.
"""

Time: time
"""
Declared as `Time = time`.
"""

Timestamp: datetime
"""
Declared as `Timestamp = datetime`.
"""

def DateFromTicks(ticks: float) -> Date:
  """
  Returns `Date(*time.localtime(ticks)[:3])`.
  """
  ...

def TimeFromTicks(ticks: float) -> Time:
  """
  Returns `Time(*time.localtime(ticks)[3:6])`.
  """
  ...

def TimestampFromTicks(ticks: float) -> Timestamp:
  """
  Returns `Timestamp(*time.localtime(ticks)[:6])`.
  """
  ...

version_info: tuple[int, int, int]
"""
Access `sqlite3.dbapi2.version_info` as a `tuple[int, int, int]` value after importing `sqlite3.dbapi2`.
"""

sqlite_version_info: tuple[int, int, int]
"""
Version number of the runtime SQLite library as a `tuple` of
"""

Binary: memoryview
"""
Declared as `Binary = memoryview`.
"""

PARSE_COLNAMES: int
"""
Declared as `PARSE_COLNAMES = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

PARSE_DECLTYPES: int
"""
Declared as `PARSE_DECLTYPES = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_ALTER_TABLE: int
"""
Declared as `SQLITE_ALTER_TABLE = 26`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_ANALYZE: int
"""
Declared as `SQLITE_ANALYZE = 28`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_ATTACH: int
"""
Declared as `SQLITE_ATTACH = 24`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CREATE_INDEX: int
"""
Declared as `SQLITE_CREATE_INDEX = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CREATE_TABLE: int
"""
Declared as `SQLITE_CREATE_TABLE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CREATE_TEMP_INDEX: int
"""
Declared as `SQLITE_CREATE_TEMP_INDEX = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CREATE_TEMP_TABLE: int
"""
Declared as `SQLITE_CREATE_TEMP_TABLE = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CREATE_TEMP_TRIGGER: int
"""
Declared as `SQLITE_CREATE_TEMP_TRIGGER = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CREATE_TEMP_VIEW: int
"""
Declared as `SQLITE_CREATE_TEMP_VIEW = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CREATE_TRIGGER: int
"""
Declared as `SQLITE_CREATE_TRIGGER = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CREATE_VIEW: int
"""
Declared as `SQLITE_CREATE_VIEW = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CREATE_VTABLE: int
"""
Declared as `SQLITE_CREATE_VTABLE = 29`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DELETE: int
"""
Declared as `SQLITE_DELETE = 9`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DENY: int
"""
Declared as `SQLITE_DENY = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DETACH: int
"""
Declared as `SQLITE_DETACH = 25`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DONE: int
"""
Declared as `SQLITE_DONE = 101`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DROP_INDEX: int
"""
Declared as `SQLITE_DROP_INDEX = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DROP_TABLE: int
"""
Declared as `SQLITE_DROP_TABLE = 11`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DROP_TEMP_INDEX: int
"""
Declared as `SQLITE_DROP_TEMP_INDEX = 12`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DROP_TEMP_TABLE: int
"""
Declared as `SQLITE_DROP_TEMP_TABLE = 13`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DROP_TEMP_TRIGGER: int
"""
Declared as `SQLITE_DROP_TEMP_TRIGGER = 14`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DROP_TEMP_VIEW: int
"""
Declared as `SQLITE_DROP_TEMP_VIEW = 15`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DROP_TRIGGER: int
"""
Declared as `SQLITE_DROP_TRIGGER = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DROP_VIEW: int
"""
Declared as `SQLITE_DROP_VIEW = 17`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DROP_VTABLE: int
"""
Declared as `SQLITE_DROP_VTABLE = 30`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_FUNCTION: int
"""
Declared as `SQLITE_FUNCTION = 31`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IGNORE: int
"""
Declared as `SQLITE_IGNORE = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_INSERT: int
"""
Declared as `SQLITE_INSERT = 18`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_OK: int
"""
Declared as `SQLITE_OK = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_PRAGMA: int
"""
Declared as `SQLITE_PRAGMA = 19`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_READ: int
"""
Declared as `SQLITE_READ = 20`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_RECURSIVE: int
"""
Declared as `SQLITE_RECURSIVE = 33`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_REINDEX: int
"""
Declared as `SQLITE_REINDEX = 27`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_SAVEPOINT: int
"""
Declared as `SQLITE_SAVEPOINT = 32`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_SELECT: int
"""
Declared as `SQLITE_SELECT = 21`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_TRANSACTION: int
"""
Declared as `SQLITE_TRANSACTION = 22`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_UPDATE: int
"""
Declared as `SQLITE_UPDATE = 23`. Use the symbolic name because values can differ between platforms or releases.
"""

def adapt(obj: Any, proto: Any, /) -> Any:
  """
  Call `sqlite3.dbapi2.adapt(obj, proto)`. The annotated result is `Any`.
  """
  ...

def adapt(obj: Any, proto: Any, alt: _T, /) -> Any | _T:
  """
  Call `sqlite3.dbapi2.adapt(obj, proto, alt)`. The annotated result is `Any | _T`.
  """
  ...

adapters: dict[tuple[type[Any], type[Any]], _Adapter[Any]]
"""
Access `sqlite3.dbapi2.adapters` as a `dict[tuple[type[Any], type[Any]], _Adapter[Any]]` value after importing `sqlite3.dbapi2`.
"""

def complete_statement(statement: str) -> bool:
  """
  Return `True` if the string *statement* appears to contain one or more complete SQL statements. No syntactic verification or parsing of any kind is performed, other than checking that there are no unclosed string literals and the statement is terminated by a semicolon.
  """
  ...

def connect(database: StrOrBytesPath, timeout: float=5.0, detect_types: int=0, isolation_level: _IsolationLevel='DEFERRED', check_same_thread: bool=True, cached_statements: int=128, uri: bool=False, *, autocommit: bool=...) -> Connection:
  """
  Open a connection to an SQLite database.
  """
  ...

def connect(database: StrOrBytesPath, timeout: float, detect_types: int, isolation_level: _IsolationLevel, check_same_thread: bool, factory: type[_ConnectionT], cached_statements: int=128, uri: bool=False, *, autocommit: bool=...) -> _ConnectionT:
  """
  Open a connection to an SQLite database.
  """
  ...

def connect(database: StrOrBytesPath, timeout: float=5.0, detect_types: int=0, isolation_level: _IsolationLevel='DEFERRED', check_same_thread: bool=True, *, factory: type[_ConnectionT], cached_statements: int=128, uri: bool=False, autocommit: bool=...) -> _ConnectionT:
  """
  Open a connection to an SQLite database.
  """
  ...

def connect(database: StrOrBytesPath, timeout: float=5.0, detect_types: int=0, isolation_level: _IsolationLevel='DEFERRED', check_same_thread: bool=True, cached_statements: int=128, uri: bool=False) -> Connection:
  """
  Open a connection to an SQLite database.
  """
  ...

def connect(database: StrOrBytesPath, timeout: float, detect_types: int, isolation_level: _IsolationLevel, check_same_thread: bool, factory: type[_ConnectionT], cached_statements: int=128, uri: bool=False) -> _ConnectionT:
  """
  Open a connection to an SQLite database.
  """
  ...

def connect(database: StrOrBytesPath, timeout: float=5.0, detect_types: int=0, isolation_level: _IsolationLevel='DEFERRED', check_same_thread: bool=True, *, factory: type[_ConnectionT], cached_statements: int=128, uri: bool=False) -> _ConnectionT:
  """
  Open a connection to an SQLite database.
  """
  ...

converters: dict[str, _Converter]
"""
Access `sqlite3.dbapi2.converters` as a `dict[str, _Converter]` value after importing `sqlite3.dbapi2`.
"""

def enable_callback_tracebacks(enable: bool, /) -> None:
  """
  Enable or disable callback tracebacks. By default you will not get any tracebacks in user-defined functions, aggregates, converters, authorizer callbacks etc. If you want to debug them, you can call this function with *flag* set to `True`. Afterwards, you will get tracebacks from callbacks on `sys.stderr`. Use `False` to disable the feature again.
  """
  ...

def register_adapter(type: type[_T], adapter: _Adapter[_T], /) -> None:
  """
  Register an *adapter* `callable` to adapt the Python type *type* into an SQLite type. The adapter is called with a Python object of type *type* as its sole argument, and must return a value of a
  """
  ...

def register_converter(typename: str, converter: _Converter, /) -> None:
  """
  Register the *converter* `callable` to convert SQLite objects of type *typename* into a Python object of a specific type. The converter is invoked for all SQLite values of type *typename*; it is passed a `bytes` object and should return an object of the desired Python type. Consult the parameter *detect_types* of
  """
  ...

sqlite_version: str
"""
Version number of the runtime SQLite library as a string.
"""

Connection: sqlite3.Connection
"""
Re-exported from `sqlite3`. Import `Connection` from this public module.
"""

Cursor: sqlite3.Cursor
"""
Re-exported from `sqlite3`. Import `Cursor` from this public module.
"""

DatabaseError: sqlite3.DatabaseError
"""
Re-exported from `sqlite3`. Import `DatabaseError` from this public module.
"""

DataError: sqlite3.DataError
"""
Re-exported from `sqlite3`. Import `DataError` from this public module.
"""

Error: sqlite3.Error
"""
Re-exported from `sqlite3`. Import `Error` from this public module.
"""

IntegrityError: sqlite3.IntegrityError
"""
Re-exported from `sqlite3`. Import `IntegrityError` from this public module.
"""

InterfaceError: sqlite3.InterfaceError
"""
Re-exported from `sqlite3`. Import `InterfaceError` from this public module.
"""

InternalError: sqlite3.InternalError
"""
Re-exported from `sqlite3`. Import `InternalError` from this public module.
"""

NotSupportedError: sqlite3.NotSupportedError
"""
Re-exported from `sqlite3`. Import `NotSupportedError` from this public module.
"""

OperationalError: sqlite3.OperationalError
"""
Re-exported from `sqlite3`. Import `OperationalError` from this public module.
"""

PrepareProtocol: sqlite3.PrepareProtocol
"""
Re-exported from `sqlite3`. Import `PrepareProtocol` from this public module.
"""

ProgrammingError: sqlite3.ProgrammingError
"""
Re-exported from `sqlite3`. Import `ProgrammingError` from this public module.
"""

Row: sqlite3.Row
"""
Re-exported from `sqlite3`. Import `Row` from this public module.
"""

Warning: sqlite3.Warning
"""
Re-exported from `sqlite3`. Import `Warning` from this public module.
"""

LEGACY_TRANSACTION_CONTROL: int
"""
Declared as `LEGACY_TRANSACTION_CONTROL = -1`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_DEFENSIVE: int
"""
Declared as `SQLITE_DBCONFIG_DEFENSIVE = 1010`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_DQS_DDL: int
"""
Declared as `SQLITE_DBCONFIG_DQS_DDL = 1014`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_DQS_DML: int
"""
Declared as `SQLITE_DBCONFIG_DQS_DML = 1013`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_ENABLE_FKEY: int
"""
Declared as `SQLITE_DBCONFIG_ENABLE_FKEY = 1002`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_ENABLE_FTS3_TOKENIZER: int
"""
Declared as `SQLITE_DBCONFIG_ENABLE_FTS3_TOKENIZER = 1004`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_ENABLE_LOAD_EXTENSION: int
"""
Declared as `SQLITE_DBCONFIG_ENABLE_LOAD_EXTENSION = 1005`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_ENABLE_QPSG: int
"""
Declared as `SQLITE_DBCONFIG_ENABLE_QPSG = 1007`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_ENABLE_TRIGGER: int
"""
Declared as `SQLITE_DBCONFIG_ENABLE_TRIGGER = 1003`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_ENABLE_VIEW: int
"""
Declared as `SQLITE_DBCONFIG_ENABLE_VIEW = 1015`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_LEGACY_ALTER_TABLE: int
"""
Declared as `SQLITE_DBCONFIG_LEGACY_ALTER_TABLE = 1012`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_LEGACY_FILE_FORMAT: int
"""
Declared as `SQLITE_DBCONFIG_LEGACY_FILE_FORMAT = 1016`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_NO_CKPT_ON_CLOSE: int
"""
Declared as `SQLITE_DBCONFIG_NO_CKPT_ON_CLOSE = 1006`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_RESET_DATABASE: int
"""
Declared as `SQLITE_DBCONFIG_RESET_DATABASE = 1009`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_TRIGGER_EQP: int
"""
Declared as `SQLITE_DBCONFIG_TRIGGER_EQP = 1008`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_TRUSTED_SCHEMA: int
"""
Declared as `SQLITE_DBCONFIG_TRUSTED_SCHEMA = 1017`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_DBCONFIG_WRITABLE_SCHEMA: int
"""
Declared as `SQLITE_DBCONFIG_WRITABLE_SCHEMA = 1011`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_KEYWORDS: tuple[str, ...]
"""
Reference `sqlite3.dbapi2.SQLITE_KEYWORDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sqlite3.dbapi2, 'SQLITE_KEYWORDS')` on other platforms.
"""

SQLITE_ABORT: int
"""
Declared as `SQLITE_ABORT = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_ABORT_ROLLBACK: int
"""
Declared as `SQLITE_ABORT_ROLLBACK = 516`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_AUTH: int
"""
Declared as `SQLITE_AUTH = 23`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_AUTH_USER: int
"""
Declared as `SQLITE_AUTH_USER = 279`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_BUSY: int
"""
Declared as `SQLITE_BUSY = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_BUSY_RECOVERY: int
"""
Declared as `SQLITE_BUSY_RECOVERY = 261`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_BUSY_SNAPSHOT: int
"""
Declared as `SQLITE_BUSY_SNAPSHOT = 517`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_BUSY_TIMEOUT: int
"""
Declared as `SQLITE_BUSY_TIMEOUT = 773`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CANTOPEN: int
"""
Declared as `SQLITE_CANTOPEN = 14`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CANTOPEN_CONVPATH: int
"""
Declared as `SQLITE_CANTOPEN_CONVPATH = 1038`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CANTOPEN_DIRTYWAL: int
"""
Declared as `SQLITE_CANTOPEN_DIRTYWAL = 1294`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CANTOPEN_FULLPATH: int
"""
Declared as `SQLITE_CANTOPEN_FULLPATH = 782`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CANTOPEN_ISDIR: int
"""
Declared as `SQLITE_CANTOPEN_ISDIR = 526`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CANTOPEN_NOTEMPDIR: int
"""
Declared as `SQLITE_CANTOPEN_NOTEMPDIR = 270`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CANTOPEN_SYMLINK: int
"""
Declared as `SQLITE_CANTOPEN_SYMLINK = 1550`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT: int
"""
Declared as `SQLITE_CONSTRAINT = 19`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_CHECK: int
"""
Declared as `SQLITE_CONSTRAINT_CHECK = 275`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_COMMITHOOK: int
"""
Declared as `SQLITE_CONSTRAINT_COMMITHOOK = 531`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_FOREIGNKEY: int
"""
Declared as `SQLITE_CONSTRAINT_FOREIGNKEY = 787`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_FUNCTION: int
"""
Declared as `SQLITE_CONSTRAINT_FUNCTION = 1043`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_NOTNULL: int
"""
Declared as `SQLITE_CONSTRAINT_NOTNULL = 1299`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_PINNED: int
"""
Declared as `SQLITE_CONSTRAINT_PINNED = 2835`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_PRIMARYKEY: int
"""
Declared as `SQLITE_CONSTRAINT_PRIMARYKEY = 1555`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_ROWID: int
"""
Declared as `SQLITE_CONSTRAINT_ROWID = 2579`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_TRIGGER: int
"""
Declared as `SQLITE_CONSTRAINT_TRIGGER = 1811`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_UNIQUE: int
"""
Declared as `SQLITE_CONSTRAINT_UNIQUE = 2067`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CONSTRAINT_VTAB: int
"""
Declared as `SQLITE_CONSTRAINT_VTAB = 2323`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CORRUPT: int
"""
Declared as `SQLITE_CORRUPT = 11`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CORRUPT_INDEX: int
"""
Declared as `SQLITE_CORRUPT_INDEX = 779`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CORRUPT_SEQUENCE: int
"""
Declared as `SQLITE_CORRUPT_SEQUENCE = 523`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_CORRUPT_VTAB: int
"""
Declared as `SQLITE_CORRUPT_VTAB = 267`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_EMPTY: int
"""
Declared as `SQLITE_EMPTY = 16`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_ERROR: int
"""
Declared as `SQLITE_ERROR = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_ERROR_MISSING_COLLSEQ: int
"""
Declared as `SQLITE_ERROR_MISSING_COLLSEQ = 257`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_ERROR_RETRY: int
"""
Declared as `SQLITE_ERROR_RETRY = 513`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_ERROR_SNAPSHOT: int
"""
Declared as `SQLITE_ERROR_SNAPSHOT = 769`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_FORMAT: int
"""
Declared as `SQLITE_FORMAT = 24`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_FULL: int
"""
Declared as `SQLITE_FULL = 13`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_INTERNAL: int
"""
Declared as `SQLITE_INTERNAL = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_INTERRUPT: int
"""
Declared as `SQLITE_INTERRUPT = 9`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR: int
"""
Declared as `SQLITE_IOERR = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_ACCESS: int
"""
Declared as `SQLITE_IOERR_ACCESS = 3338`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_AUTH: int
"""
Declared as `SQLITE_IOERR_AUTH = 7178`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_BEGIN_ATOMIC: int
"""
Declared as `SQLITE_IOERR_BEGIN_ATOMIC = 7434`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_BLOCKED: int
"""
Declared as `SQLITE_IOERR_BLOCKED = 2826`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_CHECKRESERVEDLOCK: int
"""
Declared as `SQLITE_IOERR_CHECKRESERVEDLOCK = 3594`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_CLOSE: int
"""
Declared as `SQLITE_IOERR_CLOSE = 4106`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_COMMIT_ATOMIC: int
"""
Declared as `SQLITE_IOERR_COMMIT_ATOMIC = 7690`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_CONVPATH: int
"""
Declared as `SQLITE_IOERR_CONVPATH = 6666`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_CORRUPTFS: int
"""
Declared as `SQLITE_IOERR_CORRUPTFS = 8458`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_DATA: int
"""
Declared as `SQLITE_IOERR_DATA = 8202`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_DELETE: int
"""
Declared as `SQLITE_IOERR_DELETE = 2570`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_DELETE_NOENT: int
"""
Declared as `SQLITE_IOERR_DELETE_NOENT = 5898`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_DIR_CLOSE: int
"""
Declared as `SQLITE_IOERR_DIR_CLOSE = 4362`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_DIR_FSYNC: int
"""
Declared as `SQLITE_IOERR_DIR_FSYNC = 1290`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_FSTAT: int
"""
Declared as `SQLITE_IOERR_FSTAT = 1802`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_FSYNC: int
"""
Declared as `SQLITE_IOERR_FSYNC = 1034`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_GETTEMPPATH: int
"""
Declared as `SQLITE_IOERR_GETTEMPPATH = 6410`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_LOCK: int
"""
Declared as `SQLITE_IOERR_LOCK = 3850`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_MMAP: int
"""
Declared as `SQLITE_IOERR_MMAP = 6154`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_NOMEM: int
"""
Declared as `SQLITE_IOERR_NOMEM = 3082`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_RDLOCK: int
"""
Declared as `SQLITE_IOERR_RDLOCK = 2314`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_READ: int
"""
Declared as `SQLITE_IOERR_READ = 266`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_ROLLBACK_ATOMIC: int
"""
Declared as `SQLITE_IOERR_ROLLBACK_ATOMIC = 7946`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_SEEK: int
"""
Declared as `SQLITE_IOERR_SEEK = 5642`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_SHMLOCK: int
"""
Declared as `SQLITE_IOERR_SHMLOCK = 5130`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_SHMMAP: int
"""
Declared as `SQLITE_IOERR_SHMMAP = 5386`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_SHMOPEN: int
"""
Declared as `SQLITE_IOERR_SHMOPEN = 4618`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_SHMSIZE: int
"""
Declared as `SQLITE_IOERR_SHMSIZE = 4874`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_SHORT_READ: int
"""
Declared as `SQLITE_IOERR_SHORT_READ = 522`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_TRUNCATE: int
"""
Declared as `SQLITE_IOERR_TRUNCATE = 1546`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_UNLOCK: int
"""
Declared as `SQLITE_IOERR_UNLOCK = 2058`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_VNODE: int
"""
Declared as `SQLITE_IOERR_VNODE = 6922`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_IOERR_WRITE: int
"""
Declared as `SQLITE_IOERR_WRITE = 778`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_ATTACHED: int
"""
Declared as `SQLITE_LIMIT_ATTACHED = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_COLUMN: int
"""
Declared as `SQLITE_LIMIT_COLUMN = 2`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_COMPOUND_SELECT: int
"""
Declared as `SQLITE_LIMIT_COMPOUND_SELECT = 4`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_EXPR_DEPTH: int
"""
Declared as `SQLITE_LIMIT_EXPR_DEPTH = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_FUNCTION_ARG: int
"""
Declared as `SQLITE_LIMIT_FUNCTION_ARG = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_LENGTH: int
"""
Declared as `SQLITE_LIMIT_LENGTH = 0`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_LIKE_PATTERN_LENGTH: int
"""
Declared as `SQLITE_LIMIT_LIKE_PATTERN_LENGTH = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_SQL_LENGTH: int
"""
Declared as `SQLITE_LIMIT_SQL_LENGTH = 1`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_TRIGGER_DEPTH: int
"""
Declared as `SQLITE_LIMIT_TRIGGER_DEPTH = 10`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_VARIABLE_NUMBER: int
"""
Declared as `SQLITE_LIMIT_VARIABLE_NUMBER = 9`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_VDBE_OP: int
"""
Declared as `SQLITE_LIMIT_VDBE_OP = 5`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LIMIT_WORKER_THREADS: int
"""
Declared as `SQLITE_LIMIT_WORKER_THREADS = 11`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LOCKED: int
"""
Declared as `SQLITE_LOCKED = 6`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LOCKED_SHAREDCACHE: int
"""
Declared as `SQLITE_LOCKED_SHAREDCACHE = 262`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_LOCKED_VTAB: int
"""
Declared as `SQLITE_LOCKED_VTAB = 518`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_MISMATCH: int
"""
Declared as `SQLITE_MISMATCH = 20`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_MISUSE: int
"""
Declared as `SQLITE_MISUSE = 21`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_NOLFS: int
"""
Declared as `SQLITE_NOLFS = 22`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_NOMEM: int
"""
Declared as `SQLITE_NOMEM = 7`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_NOTADB: int
"""
Declared as `SQLITE_NOTADB = 26`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_NOTFOUND: int
"""
Declared as `SQLITE_NOTFOUND = 12`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_NOTICE: int
"""
Declared as `SQLITE_NOTICE = 27`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_NOTICE_RECOVER_ROLLBACK: int
"""
Declared as `SQLITE_NOTICE_RECOVER_ROLLBACK = 539`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_NOTICE_RECOVER_WAL: int
"""
Declared as `SQLITE_NOTICE_RECOVER_WAL = 283`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_OK_LOAD_PERMANENTLY: int
"""
Declared as `SQLITE_OK_LOAD_PERMANENTLY = 256`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_OK_SYMLINK: int
"""
Declared as `SQLITE_OK_SYMLINK = 512`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_PERM: int
"""
Declared as `SQLITE_PERM = 3`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_PROTOCOL: int
"""
Declared as `SQLITE_PROTOCOL = 15`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_RANGE: int
"""
Declared as `SQLITE_RANGE = 25`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_READONLY: int
"""
Declared as `SQLITE_READONLY = 8`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_READONLY_CANTINIT: int
"""
Declared as `SQLITE_READONLY_CANTINIT = 1288`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_READONLY_CANTLOCK: int
"""
Declared as `SQLITE_READONLY_CANTLOCK = 520`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_READONLY_DBMOVED: int
"""
Declared as `SQLITE_READONLY_DBMOVED = 1032`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_READONLY_DIRECTORY: int
"""
Declared as `SQLITE_READONLY_DIRECTORY = 1544`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_READONLY_RECOVERY: int
"""
Declared as `SQLITE_READONLY_RECOVERY = 264`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_READONLY_ROLLBACK: int
"""
Declared as `SQLITE_READONLY_ROLLBACK = 776`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_ROW: int
"""
Declared as `SQLITE_ROW = 100`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_SCHEMA: int
"""
Declared as `SQLITE_SCHEMA = 17`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_TOOBIG: int
"""
Declared as `SQLITE_TOOBIG = 18`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_WARNING: int
"""
Declared as `SQLITE_WARNING = 28`. Use the symbolic name because values can differ between platforms or releases.
"""

SQLITE_WARNING_AUTOINDEX: int
"""
Declared as `SQLITE_WARNING_AUTOINDEX = 284`. Use the symbolic name because values can differ between platforms or releases.
"""

Blob: sqlite3.Blob
"""
Re-exported from `sqlite3`. Import `Blob` from this public module.
"""
