// Package sql provides a generic interface around SQL (or SQL-like) databases.
package sql // import "database/sql"

// ConvertAssign copies the value in src to the value pointed at by dest. See the documentation on [Rows.Scan] for details on conversions. dest must be a pointer or must implement [Scanner].
func ConvertAssign(scanCtx driver.ScanContext, dest any, src driver.Value) error

// Register makes a database driver available by the provided name. If Register is called twice with the same name or if driver is nil, it panics.
func Register(name string, driver driver.Driver)

// Drivers returns a sorted list of the names of the registered drivers.
func Drivers() []string

// A NamedArg is a named argument. NamedArg values may be used as arguments to [DB.Query] or [DB.Exec] and bind to the corresponding named parameter in the SQL statement.
type NamedArg struct{}

  // Name is the name of the parameter placeholder.
  Name string

  // Value is the value of the parameter. It may be assigned the same value types as the query arguments.
  Value any

// Named provides a more concise way to create [NamedArg] values.
func Named(name string, value any) NamedArg

// IsolationLevel is the transaction isolation level used in [TxOptions].
type IsolationLevel struct{}

  // String returns the name of the transaction isolation level.
  func (v IsolationLevel) String() string

// Various isolation levels that drivers may support in [DB.BeginTx]. If a driver does not support a given isolation level an error may be returned.
const LevelDefault IsolationLevel

// Various isolation levels that drivers may support in [DB.BeginTx]. If a driver does not support a given isolation level an error may be returned.
const LevelReadUncommitted IsolationLevel

// Various isolation levels that drivers may support in [DB.BeginTx]. If a driver does not support a given isolation level an error may be returned.
const LevelReadCommitted IsolationLevel

// Various isolation levels that drivers may support in [DB.BeginTx]. If a driver does not support a given isolation level an error may be returned.
const LevelWriteCommitted IsolationLevel

// Various isolation levels that drivers may support in [DB.BeginTx]. If a driver does not support a given isolation level an error may be returned.
const LevelRepeatableRead IsolationLevel

// Various isolation levels that drivers may support in [DB.BeginTx]. If a driver does not support a given isolation level an error may be returned.
const LevelSnapshot IsolationLevel

// Various isolation levels that drivers may support in [DB.BeginTx]. If a driver does not support a given isolation level an error may be returned.
const LevelSerializable IsolationLevel

// Various isolation levels that drivers may support in [DB.BeginTx]. If a driver does not support a given isolation level an error may be returned.
const LevelLinearizable IsolationLevel

// TxOptions holds the transaction options to be used in [DB.BeginTx].
type TxOptions struct{}

  // Isolation is the transaction isolation level. If zero, the driver or database's default level is used.
  Isolation IsolationLevel

  // Read only recorded by `TxOptions`. Access this field on the sql package’s `TxOptions` value.
  ReadOnly bool

// RawBytes is a byte slice that holds a reference to memory owned by the database itself. After a [Rows.Scan] into a RawBytes, the slice is only valid until the next call to [Rows.Next], [Rows.Scan], or [Rows.Close].
type RawBytes struct{}

// NullString represents a string that may be null. NullString implements the [Scanner] interface so it can be used as a scan destination:
type NullString struct{}

  // String recorded by `NullString`. Access this field on the sql package’s `NullString` value.
  String string

  // Valid is true if String is not NULL
  Valid bool

  // Scan implements the [Scanner] interface.
  func (v NullString) Scan(value any) error

  // Value implements the [driver.Valuer] interface.
  func (v NullString) Value() (driver.Value, error)

// NullInt64 represents an int64 that may be null. NullInt64 implements the [Scanner] interface so it can be used as a scan destination, similar to [NullString].
type NullInt64 struct{}

  // Int64 recorded by `NullInt64`. Access this field on the sql package’s `NullInt64` value.
  Int64 int64

  // Valid is true if Int64 is not NULL
  Valid bool

  // Scan implements the [Scanner] interface.
  func (v NullInt64) Scan(value any) error

  // Value implements the [driver.Valuer] interface.
  func (v NullInt64) Value() (driver.Value, error)

// NullInt32 represents an int32 that may be null. NullInt32 implements the [Scanner] interface so it can be used as a scan destination, similar to [NullString].
type NullInt32 struct{}

  // Int32 recorded by `NullInt32`. Access this field on the sql package’s `NullInt32` value.
  Int32 int32

  // Valid is true if Int32 is not NULL
  Valid bool

  // Scan implements the [Scanner] interface.
  func (v NullInt32) Scan(value any) error

  // Value implements the [driver.Valuer] interface.
  func (v NullInt32) Value() (driver.Value, error)

// NullInt16 represents an int16 that may be null. NullInt16 implements the [Scanner] interface so it can be used as a scan destination, similar to [NullString].
type NullInt16 struct{}

  // Int16 recorded by `NullInt16`. Access this field on the sql package’s `NullInt16` value.
  Int16 int16

  // Valid is true if Int16 is not NULL
  Valid bool

  // Scan implements the [Scanner] interface.
  func (v NullInt16) Scan(value any) error

  // Value implements the [driver.Valuer] interface.
  func (v NullInt16) Value() (driver.Value, error)

// NullByte represents a byte that may be null. NullByte implements the [Scanner] interface so it can be used as a scan destination, similar to [NullString].
type NullByte struct{}

  // Byte recorded by `NullByte`. Access this field on the sql package’s `NullByte` value.
  Byte byte

  // Valid is true if Byte is not NULL
  Valid bool

  // Scan implements the [Scanner] interface.
  func (v NullByte) Scan(value any) error

  // Value implements the [driver.Valuer] interface.
  func (v NullByte) Value() (driver.Value, error)

// NullFloat64 represents a float64 that may be null. NullFloat64 implements the [Scanner] interface so it can be used as a scan destination, similar to [NullString].
type NullFloat64 struct{}

  // Float64 recorded by `NullFloat64`. Access this field on the sql package’s `NullFloat64` value.
  Float64 float64

  // Valid is true if Float64 is not NULL
  Valid bool

  // Scan implements the [Scanner] interface.
  func (v NullFloat64) Scan(value any) error

  // Value implements the [driver.Valuer] interface.
  func (v NullFloat64) Value() (driver.Value, error)

// NullBool represents a bool that may be null. NullBool implements the [Scanner] interface so it can be used as a scan destination, similar to [NullString].
type NullBool struct{}

  // Bool recorded by `NullBool`. Access this field on the sql package’s `NullBool` value.
  Bool bool

  // Valid is true if Bool is not NULL
  Valid bool

  // Scan implements the [Scanner] interface.
  func (v NullBool) Scan(value any) error

  // Value implements the [driver.Valuer] interface.
  func (v NullBool) Value() (driver.Value, error)

// NullTime represents a [time.Time] that may be null. NullTime implements the [Scanner] interface so it can be used as a scan destination, similar to [NullString].
type NullTime struct{}

  // Time recorded by `NullTime`. Access this field on the sql package’s `NullTime` value.
  Time time.Time

  // Valid is true if Time is not NULL
  Valid bool

  // Scan implements the [Scanner] interface.
  func (v NullTime) Scan(value any) error

  // Value implements the [driver.Valuer] interface.
  func (v NullTime) Value() (driver.Value, error)

// Null represents a value that may be null. Null implements the [Scanner] interface so it can be used as a scan destination:
type Null struct{}

  // V recorded by `Null`. Access this field on the sql package’s `Null` value.
  V T

  // Valid recorded by `Null`. Access this field on the sql package’s `Null` value.
  Valid bool

  // Scan for `Null`. Check the returned error before using the result.
  func (v Null) Scan(value any) error

  // Value for `Null`. Check the returned error before using the result.
  func (v Null) Value() (driver.Value, error)

// Scanner is an interface used by [Rows.Scan].
type Scanner struct{}

  // Scan assigns a value from a database driver.
  func (v Scanner) Scan(src any) error

// Out may be used to retrieve OUTPUT value parameters from stored procedures.
type Out struct{}

  // Dest is a pointer to the value that will be set to the result of the stored procedure's OUTPUT parameter.
  Dest any

  // In is whether the parameter is an INOUT parameter. If so, the input value to the stored procedure is the dereferenced value of Dest's pointer, which is then replaced with the output value.
  In bool

// ErrNoRows is returned by [Row.Scan] when [DB.QueryRow] doesn't return a row. In such a case, QueryRow returns a placeholder [*Row] value that defers this error until a Scan.
var ErrNoRows

// DB is a database handle representing a pool of zero or more underlying connections. It's safe for concurrent use by multiple goroutines.
type DB struct{}

  // PingContext verifies a connection to the database is still alive, establishing a connection if necessary.
  func (v DB) PingContext(ctx context.Context) error

  // Ping verifies a connection to the database is still alive, establishing a connection if necessary.
  func (v DB) Ping() error

  // Close closes the database and prevents new queries from starting. Close then waits for all queries that have started processing on the server to finish.
  func (v DB) Close() error

  // SetMaxIdleConns sets the maximum number of connections in the idle connection pool.
  func (v DB) SetMaxIdleConns(n int)

  // SetMaxOpenConns sets the maximum number of open connections to the database.
  func (v DB) SetMaxOpenConns(n int)

  // SetConnMaxLifetime sets the maximum amount of time a connection may be reused.
  func (v DB) SetConnMaxLifetime(d time.Duration)

  // SetConnMaxIdleTime sets the maximum amount of time a connection may be idle.
  func (v DB) SetConnMaxIdleTime(d time.Duration)

  // Stats returns database statistics.
  func (v DB) Stats() DBStats

  // PrepareContext creates a prepared statement for later queries or executions. Multiple queries or executions may be run concurrently from the returned statement. The caller must call the statement's [*Stmt.Close] method when the statement is no longer needed.
  func (v DB) PrepareContext(ctx context.Context, query string) (*Stmt, error)

  // Prepare creates a prepared statement for later queries or executions. Multiple queries or executions may be run concurrently from the returned statement. The caller must call the statement's [*Stmt.Close] method when the statement is no longer needed.
  func (v DB) Prepare(query string) (*Stmt, error)

  // ExecContext executes a query without returning any rows. The args are for any placeholder parameters in the query.
  func (v DB) ExecContext(ctx context.Context, query string, args ...any) (Result, error)

  // Exec executes a query without returning any rows. The args are for any placeholder parameters in the query.
  func (v DB) Exec(query string, args ...any) (Result, error)

  // QueryContext executes a query that returns rows, typically a SELECT. The args are for any placeholder parameters in the query.
  func (v DB) QueryContext(ctx context.Context, query string, args ...any) (*Rows, error)

  // Query executes a query that returns rows, typically a SELECT. The args are for any placeholder parameters in the query.
  func (v DB) Query(query string, args ...any) (*Rows, error)

  // QueryRowContext executes a query that is expected to return at most one row. QueryRowContext always returns a non-nil value. Errors are deferred until [Row]'s Scan method is called. If the query selects no rows, the [*Row.Scan] will return [ErrNoRows]. Otherwise, [*Row.Scan] scans the first selected row and discards the rest.
  func (v DB) QueryRowContext(ctx context.Context, query string, args ...any) *Row

  // QueryRow executes a query that is expected to return at most one row. QueryRow always returns a non-nil value. Errors are deferred until [Row]'s Scan method is called. If the query selects no rows, the [*Row.Scan] will return [ErrNoRows]. Otherwise, [*Row.Scan] scans the first selected row and discards the rest.
  func (v DB) QueryRow(query string, args ...any) *Row

  // BeginTx starts a transaction.
  func (v DB) BeginTx(ctx context.Context, opts *TxOptions) (*Tx, error)

  // Begin starts a transaction. The default isolation level is dependent on the driver.
  func (v DB) Begin() (*Tx, error)

  // Driver returns the database's underlying driver.
  func (v DB) Driver() driver.Driver

  // Conn returns a single connection by either opening a new connection or returning an existing connection from the connection pool. Conn will block until either a connection is returned or ctx is canceled. Queries run on the same Conn will be run in the same database session.
  func (v DB) Conn(ctx context.Context) (*Conn, error)

// OpenDB opens a database using a [driver.Connector], allowing drivers to bypass a string based data source name.
func OpenDB(c driver.Connector) *DB

// Open opens a database specified by its database driver name and a driver-specific data source name, usually consisting of at least a database name and connection information.
func Open(driverName, dataSourceName string) (*DB, error)

// DBStats contains database statistics.
type DBStats struct{}

  // Maximum number of open connections to the database.
  MaxOpenConnections int

  // Pool Status
  OpenConnections int

  // The number of connections currently in use.
  InUse int

  // The number of idle connections.
  Idle int

  // Counters
  WaitCount int64

  // The total time blocked waiting for a new connection.
  WaitDuration time.Duration

  // The total number of connections closed due to SetMaxIdleConns.
  MaxIdleClosed int64

  // The total number of connections closed due to SetConnMaxIdleTime.
  MaxIdleTimeClosed int64

  // The total number of connections closed due to SetConnMaxLifetime.
  MaxLifetimeClosed int64

// ErrConnDone is returned by any operation that is performed on a connection that has already been returned to the connection pool.
var ErrConnDone

// Conn represents a single database connection rather than a pool of database connections. Prefer running queries from [DB] unless there is a specific need for a continuous single database connection.
type Conn struct{}

  // PingContext verifies the connection to the database is still alive.
  func (v Conn) PingContext(ctx context.Context) error

  // ExecContext executes a query without returning any rows. The args are for any placeholder parameters in the query.
  func (v Conn) ExecContext(ctx context.Context, query string, args ...any) (Result, error)

  // QueryContext executes a query that returns rows, typically a SELECT. The args are for any placeholder parameters in the query.
  func (v Conn) QueryContext(ctx context.Context, query string, args ...any) (*Rows, error)

  // QueryRowContext executes a query that is expected to return at most one row. QueryRowContext always returns a non-nil value. Errors are deferred until the [*Row.Scan] method is called. If the query selects no rows, the [*Row.Scan] will return [ErrNoRows]. Otherwise, the [*Row.Scan] scans the first selected row and discards the rest.
  func (v Conn) QueryRowContext(ctx context.Context, query string, args ...any) *Row

  // PrepareContext creates a prepared statement for later queries or executions. Multiple queries or executions may be run concurrently from the returned statement. The caller must call the statement's [*Stmt.Close] method when the statement is no longer needed.
  func (v Conn) PrepareContext(ctx context.Context, query string) (*Stmt, error)

  // Raw executes f exposing the underlying driver connection for the duration of f. The driverConn must not be used outside of f.
  func (v Conn) Raw(f func(driverConn any) error) (err error)

  // BeginTx starts a transaction.
  func (v Conn) BeginTx(ctx context.Context, opts *TxOptions) (*Tx, error)

  // Close returns the connection to the connection pool. All operations after a Close will return with [ErrConnDone]. Close is safe to call concurrently with other operations and will block until all other operations finish. It may be useful to first cancel any used context and then call close directly after.
  func (v Conn) Close() error

// Tx is an in-progress database transaction.
type Tx struct{}

  // Commit commits the transaction.
  func (v Tx) Commit() error

  // Rollback aborts the transaction.
  func (v Tx) Rollback() error

  // PrepareContext creates a prepared statement for use within a transaction.
  func (v Tx) PrepareContext(ctx context.Context, query string) (*Stmt, error)

  // Prepare creates a prepared statement for use within a transaction.
  func (v Tx) Prepare(query string) (*Stmt, error)

  // StmtContext returns a transaction-specific prepared statement from an existing statement.
  func (v Tx) StmtContext(ctx context.Context, stmt *Stmt) *Stmt

  // Stmt returns a transaction-specific prepared statement from an existing statement.
  func (v Tx) Stmt(stmt *Stmt) *Stmt

  // ExecContext executes a query that doesn't return rows. For example: an INSERT and UPDATE.
  func (v Tx) ExecContext(ctx context.Context, query string, args ...any) (Result, error)

  // Exec executes a query that doesn't return rows. For example: an INSERT and UPDATE.
  func (v Tx) Exec(query string, args ...any) (Result, error)

  // QueryContext executes a query that returns rows, typically a SELECT.
  func (v Tx) QueryContext(ctx context.Context, query string, args ...any) (*Rows, error)

  // Query executes a query that returns rows, typically a SELECT.
  func (v Tx) Query(query string, args ...any) (*Rows, error)

  // QueryRowContext executes a query that is expected to return at most one row. QueryRowContext always returns a non-nil value. Errors are deferred until [Row]'s Scan method is called. If the query selects no rows, the [*Row.Scan] will return [ErrNoRows]. Otherwise, the [*Row.Scan] scans the first selected row and discards the rest.
  func (v Tx) QueryRowContext(ctx context.Context, query string, args ...any) *Row

  // QueryRow executes a query that is expected to return at most one row. QueryRow always returns a non-nil value. Errors are deferred until [Row]'s Scan method is called. If the query selects no rows, the [*Row.Scan] will return [ErrNoRows]. Otherwise, the [*Row.Scan] scans the first selected row and discards the rest.
  func (v Tx) QueryRow(query string, args ...any) *Row

// ErrTxDone is returned by any operation that is performed on a transaction that has already been committed or rolled back.
var ErrTxDone

// Stmt is a prepared statement. A Stmt is safe for concurrent use by multiple goroutines.
type Stmt struct{}

  // ExecContext executes a prepared statement with the given arguments and returns a [Result] summarizing the effect of the statement.
  func (v Stmt) ExecContext(ctx context.Context, args ...any) (Result, error)

  // Exec executes a prepared statement with the given arguments and returns a [Result] summarizing the effect of the statement.
  func (v Stmt) Exec(args ...any) (Result, error)

  // QueryContext executes a prepared query statement with the given arguments and returns the query results as a [*Rows].
  func (v Stmt) QueryContext(ctx context.Context, args ...any) (*Rows, error)

  // Query executes a prepared query statement with the given arguments and returns the query results as a *Rows.
  func (v Stmt) Query(args ...any) (*Rows, error)

  // QueryRowContext executes a prepared query statement with the given arguments. If an error occurs during the execution of the statement, that error will be returned by a call to Scan on the returned [*Row], which is always non-nil. If the query selects no rows, the [*Row.Scan] will return [ErrNoRows]. Otherwise, the [*Row.Scan] scans the first selected row and discards the rest.
  func (v Stmt) QueryRowContext(ctx context.Context, args ...any) *Row

  // QueryRow executes a prepared query statement with the given arguments. If an error occurs during the execution of the statement, that error will be returned by a call to Scan on the returned [*Row], which is always non-nil. If the query selects no rows, the [*Row.Scan] will return [ErrNoRows]. Otherwise, the [*Row.Scan] scans the first selected row and discards the rest.
  func (v Stmt) QueryRow(args ...any) *Row

  // Close closes the statement.
  func (v Stmt) Close() error

// Rows is the result of a query. Its cursor starts before the first row of the result set. Use [Rows.Next] to advance from row to row.
type Rows struct{}

  // Next prepares the next result row for reading with the [Rows.Scan] method. It returns true on success, or false if there is no next result row or an error happened while preparing it. [Rows.Err] should be consulted to distinguish between the two cases.
  func (v Rows) Next() bool

  // NextResultSet prepares the next result set for reading. It reports whether there is further result sets, or false if there is no further result set or if there is an error advancing to it. The [Rows.Err] method should be consulted to distinguish between the two cases.
  func (v Rows) NextResultSet() bool

  // Err returns the error, if any, that was encountered during iteration. Err may be called after an explicit or implicit [Rows.Close].
  func (v Rows) Err() error

  // Columns returns the column names. Columns returns an error if the rows are closed.
  func (v Rows) Columns() ([]string, error)

  // ColumnTypes returns column information such as column type, length, and nullable. Some information may not be available from some drivers.
  func (v Rows) ColumnTypes() ([]*ColumnType, error)

  // Scan copies the columns in the current row into the values pointed at by dest. The number of values in dest must be the same as the number of columns in [Rows].
  func (v Rows) Scan(dest ...any) error

  // Close closes the [Rows], preventing further enumeration. If [Rows.Next] is called and returns false and there are no further result sets, the [Rows] are closed automatically and it will suffice to check the result of [Rows.Err]. Close is idempotent and does not affect the result of [Rows.Err].
  func (v Rows) Close() error

// ColumnType contains the name and type of a column.
type ColumnType struct{}

  // Name returns the name or alias of the column.
  func (v ColumnType) Name() string

  // Length returns the column type length for variable length column types such as text and binary field types. If the type length is unbounded the value will be [math.MaxInt64] (any database limits will still apply). If the column type is not variable length, such as an int, or if not supported by the driver ok is false.
  func (v ColumnType) Length() (length int64, ok bool)

  // DecimalSize returns the scale and precision of a decimal type. If not applicable or if not supported ok is false.
  func (v ColumnType) DecimalSize() (precision, scale int64, ok bool)

  // ScanType returns a Go type suitable for scanning into using [Rows.Scan]. If a driver does not support this property ScanType will return the type of an empty interface.
  func (v ColumnType) ScanType() reflect.Type

  // Nullable reports whether the column may be null. If a driver does not support this property ok will be false.
  func (v ColumnType) Nullable() (nullable, ok bool)

  // DatabaseTypeName returns the database system name of the column type. If an empty string is returned, then the driver type name is not supported. Consult your driver documentation for a list of driver data types. [ColumnType.Length] specifiers are not included. Common type names include "VARCHAR", "TEXT", "NVARCHAR", "DECIMAL", "BOOL", "INT", and "BIGINT".
  func (v ColumnType) DatabaseTypeName() string

// Row is the result of calling [DB.QueryRow] to select a single row.
type Row struct{}

  // Scan copies the columns from the matched row into the values pointed at by dest. See the documentation on [Rows.Scan] for details. If more than one row matches the query, Scan uses the first row and discards the rest. If no row matches the query, Scan returns [ErrNoRows].
  func (v Row) Scan(dest ...any) error

  // Err provides a way for wrapping packages to check for query errors without calling [Row.Scan]. Err returns the error, if any, that was encountered while running the query. If this error is not nil, this error will also be returned from [Row.Scan].
  func (v Row) Err() error

// A Result summarizes an executed SQL command.
type Result struct{}

  // LastInsertId returns the integer generated by the database in response to a command. Typically this will be from an "auto increment" column when inserting a new row. Not all databases support this feature, and the syntax of such statements varies.
  func (v Result) LastInsertId() (int64, error)

  // RowsAffected returns the number of rows affected by an update, insert, or delete. Not every database or database driver may support this.
  func (v Result) RowsAffected() (int64, error)
