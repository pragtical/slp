"""
The sqlite3 extension module provides a DB-API 2.0 (PEP 249) compliant interface to the SQLite library, and requires SQLite 3.15.2 or newer.
"""

class Error(Exception):
  """
  Common base class for all non-exit exceptions.
  """

  sqlite_errorcode: int
  """
  Read `value.sqlite_errorcode` on a `Error` instance. The annotated type is `int`.
  """

  sqlite_errorname: str
  """
  Read `value.sqlite_errorname` on a `Error` instance. The annotated type is `str`.
  """

class DatabaseError(Error):
  """
  Common base class for all non-exit exceptions.
  """

class DataError(DatabaseError):
  """
  Common base class for all non-exit exceptions.
  """

class IntegrityError(DatabaseError):
  """
  Common base class for all non-exit exceptions.
  """

class InterfaceError(Error):
  """
  Common base class for all non-exit exceptions.
  """

class InternalError(DatabaseError):
  """
  Common base class for all non-exit exceptions.
  """

class NotSupportedError(DatabaseError):
  """
  Common base class for all non-exit exceptions.
  """

class OperationalError(DatabaseError):
  """
  Common base class for all non-exit exceptions.
  """

class ProgrammingError(DatabaseError):
  """
  Common base class for all non-exit exceptions.
  """

class Warning(Exception):
  """
  Common base class for all non-exit exceptions.
  """

class Connection:
  """
  SQLite database connection object.
  """

  DataError: type[DataError]
  """
  Exception raised for errors caused by problems with the processed data, like numeric values out of range, and strings which are too long. `DataError` is a subclass of `DatabaseError`.
  """

  DatabaseError: type[DatabaseError]
  """
  Exception raised for errors that are related to the database. This serves as the base exception for several types of database errors. It is only raised implicitly through the specialised subclasses. `DatabaseError` is a subclass of `Error`.
  """

  Error: type[Error]
  """
  The base class of the other exceptions in this module. Use this to catch all errors with one single `except` statement. `Error` is a subclass of `Exception`.
  """

  IntegrityError: type[IntegrityError]
  """
  Exception raised when the relational integrity of the database is affected, e.g. a foreign key check fails. It is a subclass of `DatabaseError`.
  """

  InterfaceError: type[InterfaceError]
  """
  Exception raised for misuse of the low-level SQLite C API. In other words, if this exception is raised, it probably indicates a bug in the `!sqlite3` module. `InterfaceError` is a subclass of `Error`.
  """

  InternalError: type[InternalError]
  """
  Exception raised when SQLite encounters an internal error. If this is raised, it may indicate that there is a problem with the runtime SQLite library. `InternalError` is a subclass of `DatabaseError`.
  """

  NotSupportedError: type[NotSupportedError]
  """
  Exception raised in case a method or database API is not supported by the underlying SQLite library. For example, setting *deterministic* to `True` in `Connection.create_function`, if the underlying SQLite library does not support deterministic functions. `NotSupportedError` is a subclass of `DatabaseError`.
  """

  OperationalError: type[OperationalError]
  """
  Exception raised for errors that are related to the database's operation, and not necessarily under the control of the programmer. For example, the database path is not found, or a transaction could not be processed. `OperationalError` is a subclass of `DatabaseError`.
  """

  ProgrammingError: type[ProgrammingError]
  """
  Exception raised for `!sqlite3` API programming errors, for example supplying the wrong number of bindings to a query, or trying to operate on a closed `Connection`. `ProgrammingError` is a subclass of `DatabaseError`.
  """

  Warning: type[Warning]
  """
  This exception is not currently raised by the `!sqlite3` module, but may be raised by applications using `!sqlite3`, for example if a user-defined function truncates data while inserting. `Warning` is a subclass of `Exception`.
  """

  in_transaction: bool
  """
  This read-only attribute corresponds to the low-level SQLite `autocommit mode`_.
  """

  isolation_level: _IsolationLevel
  """
  Controls the legacy transaction handling mode of `!sqlite3`. If set to `None`, transactions are never implicitly opened. If set to one of `"DEFERRED"`, `"IMMEDIATE"`, or `"EXCLUSIVE"`, corresponding to the underlying `SQLite transaction behaviour`_,
  """

  total_changes: int
  """
  Return the total number of database rows that have been modified, inserted, or deleted since the database connection was opened.
  """

  autocommit: int
  """
  This attribute controls `249`-compliant transaction behaviour.
  """

  def autocommit(self, val: int) -> None:
    """
    This attribute controls `249`-compliant transaction behaviour.
    """
    ...

  row_factory: _RowFactoryOptions
  """
  The initial `Cursor.row_factory` for `Cursor` objects created from this connection. Assigning to this attribute does not affect the `!row_factory` of existing cursors belonging to this connection, only new ones. Is `None` by default, meaning each row is returned as a `tuple`.
  """

  text_factory: Any
  """
  A `callable` that accepts a `bytes` parameter and returns a text representation of it. The callable is invoked for SQLite values with the `TEXT` data type. By default, this attribute is set to `str`.
  """

  def close(self) -> None:
    """
    Close the database connection.
    """
    ...

  def blobopen(self, table: str, column: str, row: int, /, *, readonly: bool=False, name: str='main') -> Blob:
    """
    Open and return a BLOB object.
    """
    ...

  def commit(self) -> None:
    """
    Commit any pending transaction to the database.
    """
    ...

  def create_aggregate(self, name: str, n_arg: int, aggregate_class: Callable[[], _AggregateProtocol], /) -> None:
    """
    Creates a new aggregate.
    """
    ...

  def create_aggregate(self, name: str, n_arg: int, aggregate_class: Callable[[], _AggregateProtocol]) -> None:
    """
    Creates a new aggregate.
    """
    ...

  def create_window_function(self, name: str, num_params: Literal[1], aggregate_class: Callable[[], _SingleParamWindowAggregateClass] | None, /) -> None:
    """
    Creates or redefines an aggregate window function. Non-standard.
    """
    ...

  def create_window_function(self, name: str, num_params: Literal[-1], aggregate_class: Callable[[], _AnyParamWindowAggregateClass] | None, /) -> None:
    """
    Creates or redefines an aggregate window function. Non-standard.
    """
    ...

  def create_window_function(self, name: str, num_params: int, aggregate_class: Callable[[], _WindowAggregateClass] | None, /) -> None:
    """
    Creates or redefines an aggregate window function. Non-standard.
    """
    ...

  def create_collation(self, name: str, callback: Callable[[str, str], SupportsIndex] | None, /) -> None:
    """
    Creates a collation function.
    """
    ...

  def create_function(self, name: str, narg: int, func: Callable[..., _SqliteData] | None, /, *, deterministic: bool=False) -> None:
    """
    Creates a new function.
    """
    ...

  def create_function(self, name: str, narg: int, func: Callable[..., _SqliteData] | None, *, deterministic: bool=False) -> None:
    """
    Creates a new function.
    """
    ...

  def cursor(self, factory: None=None) -> Cursor:
    """
    Return a cursor for the connection.
    """
    ...

  def cursor(self, factory: Callable[[Connection], _CursorT]) -> _CursorT:
    """
    Return a cursor for the connection.
    """
    ...

  def execute(self, sql: str, parameters: _Parameters=..., /) -> Cursor:
    """
    Executes an SQL statement.
    """
    ...

  def executemany(self, sql: str, parameters: Iterable[_Parameters], /) -> Cursor:
    """
    Repeatedly executes an SQL statement.
    """
    ...

  def executescript(self, sql_script: str, /) -> Cursor:
    """
    Executes multiple SQL statements at once.
    """
    ...

  def interrupt(self) -> None:
    """
    Abort any pending database operation.
    """
    ...

  def iterdump(self, *, filter: str | None=None) -> Generator[str]:
    """
    Returns iterator to the dump of the database in an SQL text format.
    """
    ...

  def iterdump(self) -> Generator[str]:
    """
    Returns iterator to the dump of the database in an SQL text format.
    """
    ...

  def rollback(self) -> None:
    """
    Roll back to the start of any pending transaction.
    """
    ...

  def set_authorizer(self, authorizer_callback: Callable[[int, str | None, str | None, str | None, str | None], int] | None, /) -> None:
    """
    Set authorizer callback.
    """
    ...

  def set_progress_handler(self, progress_handler: Callable[[], int | None] | None, /, n: int) -> None:
    """
    Set progress handler callback.
    """
    ...

  def set_trace_callback(self, trace_callback: Callable[[str], object] | None, /) -> None:
    """
    Set a trace callback called for each SQL statement (passed as unicode).
    """
    ...

  def set_authorizer(self, authorizer_callback: Callable[[int, str | None, str | None, str | None, str | None], int] | None) -> None:
    """
    Set authorizer callback.
    """
    ...

  def set_progress_handler(self, progress_handler: Callable[[], int | None] | None, n: int) -> None:
    """
    Set progress handler callback.
    """
    ...

  def set_trace_callback(self, trace_callback: Callable[[str], object] | None) -> None:
    """
    Set a trace callback called for each SQL statement (passed as unicode).
    """
    ...

  def enable_load_extension(self, enable: bool, /) -> None:
    """
    Enable dynamic loading of SQLite extension modules.
    """
    ...

  def load_extension(self, name: str, /, *, entrypoint: str | None=None) -> None:
    """
    Load SQLite extension module.
    """
    ...

  def load_extension(self, name: str, /) -> None:
    """
    Load SQLite extension module.
    """
    ...

  def backup(self, target: Connection, *, pages: int=-1, progress: Callable[[int, int, int], object] | None=None, name: str='main', sleep: float=0.25) -> None:
    """
    Makes a backup of the database.
    """
    ...

  def setlimit(self, category: int, limit: int, /) -> int:
    """
    Set connection run-time limits.
    """
    ...

  def getlimit(self, category: int, /) -> int:
    """
    Get connection run-time limits.
    """
    ...

  def serialize(self, *, name: str='main') -> bytes:
    """
    Serialize a database into a byte string.
    """
    ...

  def deserialize(self, data: ReadableBuffer, /, *, name: str='main') -> None:
    """
    Load a serialized database.
    """
    ...

  def getconfig(self, op: int, /) -> bool:
    """
    Query a boolean connection configuration option.
    """
    ...

  def setconfig(self, op: int, enable: bool=True, /) -> bool:
    """
    Set a boolean connection configuration option.
    """
    ...

class Cursor:
  """
  SQLite database cursor class.
  """

  arraysize: int
  """
  Read/write attribute that controls the number of rows returned by `fetchmany`. The default value is 1 which means a single row would be fetched per call.
  """

  connection: Connection
  """
  Read-only attribute that provides the SQLite database Connection` belonging to the cursor.  A `Cursor` object created by calling :meth:`con.cursor() will have a
  """

  description: tuple[tuple[str, None, None, None, None, None, None], ...] | MaybeNone
  """
  Read-only attribute that provides the column names of the last query. To remain compatible with the Python DB API, it returns a 7-tuple for each column where the last six items of each tuple are `None`.
  """

  lastrowid: int | None
  """
  Read-only attribute that provides the row id of the last inserted row. It is only updated after successful `INSERT` or `REPLACE` statements using the `execute` method.  For other statements, after
  """

  row_factory: _RowFactoryOptions
  """
  Control how a row fetched from this `!Cursor` is represented. If `None`, a row is represented as a `tuple`. Can be set to the included `sqlite3.Row`; or a `callable` that accepts two arguments, a `Cursor` object and the `!tuple` of row values, and returns a custom object representing an SQLite row.
  """

  rowcount: int
  """
  Read-only attribute that provides the number of modified rows for `INSERT`, `UPDATE`, `DELETE`, and `REPLACE` statements; is `-1` for other statements, including `CTE (Common Table Expression)` queries. It is only updated by the `execute` and `executemany` methods, after the statement has run to completion. This means that any resulting rows must be fetched in order for
  """

  def close(self) -> None:
    """
    Closes the cursor.
    """
    ...

  def execute(self, sql: str, parameters: _Parameters=(), /) -> Cursor:
    """
    Executes an SQL statement.
    """
    ...

  def executemany(self, sql: str, seq_of_parameters: Iterable[_Parameters], /) -> Cursor:
    """
    Repeatedly executes an SQL statement.
    """
    ...

  def executescript(self, sql_script: str, /) -> Cursor:
    """
    Executes multiple SQL statements at once.
    """
    ...

  def fetchall(self) -> list[Any]:
    """
    Fetches all rows from the resultset.
    """
    ...

  def fetchmany(self, size: int | None=1) -> list[Any]:
    """
    Fetches several rows from the resultset.
    """
    ...

  def fetchone(self) -> Any:
    """
    Fetches one row from the resultset.
    """
    ...

  def setinputsizes(self, sizes: Unused, /) -> None:
    """
    Required by DB-API. Does nothing in sqlite3.
    """
    ...

  def setoutputsize(self, size: Unused, column: Unused=None, /) -> None:
    """
    Required by DB-API. Does nothing in sqlite3.
    """
    ...

class PrepareProtocol:
  """
  PEP 246 style object adaption protocol type.
  """

class Row:
  """
  A `!Row` instance serves as a highly optimized
  """

  def keys(self) -> list[str]:
    """
    Returns the keys of the row.
    """
    ...

class Blob:
  """
  A `Blob` instance is a `file-like object` that can read and write data in an SQLite `BLOB (Binary Large OBject)`. Call `len(blob)` to get the size (number of bytes) of the blob. Use indices and `slices` for direct access to the blob data.
  """

  def close(self) -> None:
    """
    Close the blob.
    """
    ...

  def read(self, length: int=-1, /) -> bytes:
    """
    Read data at the current offset position.
    """
    ...

  def write(self, data: ReadableBuffer, /) -> None:
    """
    Write data at the current offset.
    """
    ...

  def tell(self) -> int:
    """
    Return the current access position for the blob.
    """
    ...

  def seek(self, offset: int, origin: int=0, /) -> None:
    """
    Set the current access position to offset.
    """
    ...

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

Binary: memoryview
"""
Declared as `Binary = memoryview`.
"""

Date: date
"""
Declared as `Date = date`.
"""

def DateFromTicks(ticks: float) -> Date:
  """
  Call `sqlite3.DateFromTicks(ticks)`. The annotated result is `Date`.
  """
  ...

Time: time
"""
Declared as `Time = time`.
"""

def TimeFromTicks(ticks: float) -> Time:
  """
  Call `sqlite3.TimeFromTicks(ticks)`. The annotated result is `Time`.
  """
  ...

def TimestampFromTicks(ticks: float) -> Timestamp:
  """
  Call `sqlite3.TimestampFromTicks(ticks)`. The annotated result is `Timestamp`.
  """
  ...

def adapt(obj: Any, proto: Any, /) -> Any:
  """
  Call `sqlite3.adapt(obj, proto)`. The annotated result is `Any`.
  """
  ...

def adapt(obj: Any, proto: Any, alt: _T, /) -> Any | _T:
  """
  Call `sqlite3.adapt(obj, proto, alt)`. The annotated result is `Any | _T`.
  """
  ...

adapters: dict[tuple[type[Any], type[Any]], _Adapter[Any]]
"""
Access `sqlite3.adapters` as a `dict[tuple[type[Any], type[Any]], _Adapter[Any]]` value after importing `sqlite3`.
"""

apilevel: str
"""
String constant stating the supported DB-API level. Required by the DB-API. Hard-coded to `"2.0"`.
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
Access `sqlite3.converters` as a `dict[str, _Converter]` value after importing `sqlite3`.
"""

def enable_callback_tracebacks(enable: bool, /) -> None:
  """
  Enable or disable callback tracebacks. By default you will not get any tracebacks in user-defined functions, aggregates, converters, authorizer callbacks etc. If you want to debug them, you can call this function with *flag* set to `True`. Afterwards, you will get tracebacks from callbacks on `sys.stderr`. Use `False` to disable the feature again.
  """
  ...

paramstyle: str
"""
Declared as `paramstyle = 'qmark'`.
"""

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

sqlite_version_info: tuple[int, int, int]
"""
Version number of the runtime SQLite library as a `tuple` of
"""

threadsafety: Literal[0, 1, 3]
"""
Access `sqlite3.threadsafety` as a `Literal[0, 1, 3]` value after importing `sqlite3`.
"""

version_info: tuple[int, int, int]
"""
Access `sqlite3.version_info` as a `tuple[int, int, int]` value after importing `sqlite3`.
"""

SQLITE_KEYWORDS: tuple[str, ...]
"""
Reference `sqlite3.SQLITE_KEYWORDS` by name instead of assuming a particular numeric value. Check availability with `hasattr(sqlite3, 'SQLITE_KEYWORDS')` on other platforms.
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

def enable_shared_cache(enable: int) -> None:
  """
  Call `sqlite3.enable_shared_cache(enable)`. The operation returns no value.
  """
  ...

version: str
"""
Access `sqlite3.version` as a `str` value after importing `sqlite3`.
"""
