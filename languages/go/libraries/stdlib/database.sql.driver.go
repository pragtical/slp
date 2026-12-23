// Package driver defines interfaces to be implemented by database drivers as used by package sql.
package driver // import "database/sql/driver"

// Value is a value that drivers must be able to handle. It is either nil, a type handled by a database driver's [NamedValueChecker] interface, or an instance of one of these types:
type Value struct{}

// NamedValue holds both the value name and value.
type NamedValue struct{}

  // If the Name is not empty it should be used for the parameter identifier and not the ordinal position.
  Name string

  // Ordinal position of the parameter starting from one and is always set.
  Ordinal int

  // Value is the parameter value.
  Value Value

// Driver is the interface that must be implemented by a database driver.
type Driver struct{}

  // Open returns a new connection to the database. The name is a string in a driver-specific format.
  func (v Driver) Open(name string) (Conn, error)

// If a [Driver] implements DriverContext, then [database/sql.DB] will call OpenConnector to obtain a [Connector] and then invoke that [Connector]'s Connect method to obtain each needed connection, instead of invoking the [Driver]'s Open method for each connection. The two-step sequence allows drivers to parse the name just once and also provides access to per-[Conn] contexts.
type DriverContext struct{}

  // OpenConnector must parse the name in the same format that Driver.Open parses the name parameter.
  func (v DriverContext) OpenConnector(name string) (Connector, error)

// A Connector represents a driver in a fixed configuration and can create any number of equivalent Conns for use by multiple goroutines.
type Connector struct{}

  // Connect returns a connection to the database. Connect may return a cached connection (one previously closed), but doing so is unnecessary; the sql package maintains a pool of idle connections for efficient re-use.
  func (v Connector) Connect(context.Context) (Conn, error)

  // Driver returns the underlying Driver of the Connector, mainly to maintain compatibility with the Driver method on sql.DB.
  func (v Connector) Driver() Driver

// ErrSkip may be returned by some optional interfaces' methods to indicate at runtime that the fast path is unavailable and the sql package should continue as if the optional interface was not implemented. ErrSkip is only supported where explicitly documented.
var ErrSkip

// ErrBadConn should be returned by a driver to signal to the [database/sql] package that a driver.[Conn] is in a bad state (such as the server having earlier closed the connection) and the [database/sql] package should retry on a new connection.
var ErrBadConn

// Pinger is an optional interface that may be implemented by a [Conn].
type Pinger struct{}

  // Ping for `Pinger`. Check the returned error before using the result.
  func (v Pinger) Ping(ctx context.Context) error

// Execer is an optional interface that may be implemented by a [Conn].
type Execer struct{}

  // Exec for `Execer`. Check the returned error before using the result.
  func (v Execer) Exec(query string, args []Value) (Result, error)

// ExecerContext is an optional interface that may be implemented by a [Conn].
type ExecerContext struct{}

  // Exec context for `ExecerContext`. Check the returned error before using the result.
  func (v ExecerContext) ExecContext(ctx context.Context, query string, args []NamedValue) (Result, error)

// Queryer is an optional interface that may be implemented by a [Conn].
type Queryer struct{}

  // Query for `Queryer`. Check the returned error before using the result.
  func (v Queryer) Query(query string, args []Value) (Rows, error)

// QueryerContext is an optional interface that may be implemented by a [Conn].
type QueryerContext struct{}

  // Query context for `QueryerContext`. Check the returned error before using the result.
  func (v QueryerContext) QueryContext(ctx context.Context, query string, args []NamedValue) (Rows, error)

// Conn is a connection to a database. It is not used concurrently by multiple goroutines.
type Conn struct{}

  // Prepare returns a prepared statement, bound to this connection.
  func (v Conn) Prepare(query string) (Stmt, error)

  // Close invalidates and potentially stops any current prepared statements and transactions, marking this connection as no longer in use.
  func (v Conn) Close() error

  // Begin starts and returns a new transaction.
  func (v Conn) Begin() (Tx, error)

// ConnPrepareContext enhances the [Conn] interface with context.
type ConnPrepareContext struct{}

  // PrepareContext returns a prepared statement, bound to this connection. context is for the preparation of the statement, it must not store the context within the statement itself.
  func (v ConnPrepareContext) PrepareContext(ctx context.Context, query string) (Stmt, error)

// IsolationLevel is the transaction isolation level stored in [TxOptions].
type IsolationLevel struct{}

// TxOptions holds the transaction options.
type TxOptions struct{}

  // Isolation recorded by `TxOptions`. Access this field on the driver package’s `TxOptions` value.
  Isolation IsolationLevel

  // Read only recorded by `TxOptions`. Access this field on the driver package’s `TxOptions` value.
  ReadOnly bool

// ConnBeginTx enhances the [Conn] interface with context and [TxOptions].
type ConnBeginTx struct{}

  // BeginTx starts and returns a new transaction. If the context is canceled by the user the sql package will call Tx.Rollback before discarding and closing the connection.
  func (v ConnBeginTx) BeginTx(ctx context.Context, opts TxOptions) (Tx, error)

// SessionResetter may be implemented by [Conn] to allow drivers to reset the session state associated with the connection and to signal a bad connection.
type SessionResetter struct{}

  // ResetSession is called prior to executing a query on the connection if the connection has been used before. If the driver returns ErrBadConn the connection is discarded.
  func (v SessionResetter) ResetSession(ctx context.Context) error

// Validator may be implemented by [Conn] to allow drivers to signal if a connection is valid or if it should be discarded.
type Validator struct{}

  // IsValid is called prior to placing the connection into the connection pool. The connection will be discarded if false is returned.
  func (v Validator) IsValid() bool

// Result is the result of a query execution.
type Result struct{}

  // LastInsertId returns the database's auto-generated ID after, for example, an INSERT into a table with primary key.
  func (v Result) LastInsertId() (int64, error)

  // RowsAffected returns the number of rows affected by the query.
  func (v Result) RowsAffected() (int64, error)

// Stmt is a prepared statement. It is bound to a [Conn] and not used by multiple goroutines concurrently.
type Stmt struct{}

  // Close closes the statement.
  func (v Stmt) Close() error

  // NumInput returns the number of placeholder parameters.
  func (v Stmt) NumInput() int

  // Exec executes a query that doesn't return rows, such as an INSERT or UPDATE.
  func (v Stmt) Exec(args []Value) (Result, error)

  // Query executes a query that may return rows, such as a SELECT.
  func (v Stmt) Query(args []Value) (Rows, error)

// StmtExecContext enhances the [Stmt] interface by providing Exec with context.
type StmtExecContext struct{}

  // ExecContext executes a query that doesn't return rows, such as an INSERT or UPDATE.
  func (v StmtExecContext) ExecContext(ctx context.Context, args []NamedValue) (Result, error)

// StmtQueryContext enhances the [Stmt] interface by providing Query with context.
type StmtQueryContext struct{}

  // QueryContext executes a query that may return rows, such as a SELECT.
  func (v StmtQueryContext) QueryContext(ctx context.Context, args []NamedValue) (Rows, error)

// ErrRemoveArgument may be returned from [NamedValueChecker] to instruct the [database/sql] package to not pass the argument to the driver query interface. Return when accepting query specific options or structures that aren't SQL query arguments.
var ErrRemoveArgument

// NamedValueChecker may be optionally implemented by [Conn] or [Stmt]. It provides the driver more control to handle Go and database types beyond the default [Value] types allowed.
type NamedValueChecker struct{}

  // CheckNamedValue is called before passing arguments to the driver and is called in place of any ColumnConverter. CheckNamedValue must do type validation and conversion as appropriate for the driver.
  func (v NamedValueChecker) CheckNamedValue(*NamedValue) error

// ColumnConverter may be optionally implemented by [Stmt] if the statement is aware of its own columns' types and can convert from any type to a driver [Value].
type ColumnConverter struct{}

  // ColumnConverter returns a ValueConverter for the provided column index. If the type of a specific column isn't known or shouldn't be handled specially, [DefaultParameterConverter] can be returned.
  func (v ColumnConverter) ColumnConverter(idx int) ValueConverter

// Rows is an iterator over an executed query's results.
type Rows struct{}

  // Columns returns the names of the columns. The number of columns of the result is inferred from the length of the slice. If a particular column name isn't known, an empty string should be returned for that entry.
  func (v Rows) Columns() []string

  // Close closes the rows iterator.
  func (v Rows) Close() error

  // Next is called to populate the next row of data into the provided slice. The provided slice will be the same size as the Columns() are wide.
  func (v Rows) Next(dest []Value) error

// ScanContext carries state related to the current query through a [RowsColumnScanner.ScanColumn] function to [database/sql.ConvertAssign].
type ScanContext struct{}

// RowsColumnScanner extends the [Rows] interface by providing a way for the driver to scan directly into the user-provided destination.
type RowsColumnScanner struct{}

  // NextRow advances to the next row of data. It should return io.EOF when there are no more rows.
  func (v RowsColumnScanner) NextRow() error

  // ScanColumn copies the column at the given index in the current row into the value pointed to by dest.
  func (v RowsColumnScanner) ScanColumn(scanCtx ScanContext, index int, dest any) error

// RowsNextResultSet extends the [Rows] interface by providing a way to signal the driver to advance to the next result set.
type RowsNextResultSet struct{}

  // HasNextResultSet is called at the end of the current result set and reports whether there is another result set after the current one.
  func (v RowsNextResultSet) HasNextResultSet() bool

  // NextResultSet advances the driver to the next result set even if there are remaining rows in the current result set.
  func (v RowsNextResultSet) NextResultSet() error

// RowsColumnTypeScanType may be implemented by [Rows]. It should return the value type that can be used to scan types into. For example, the database column type "bigint" this should return "[reflect.TypeOf](int64(0))".
type RowsColumnTypeScanType struct{}

  // Column type scan type for `RowsColumnTypeScanType`. Returns `reflect.Type`.
  func (v RowsColumnTypeScanType) ColumnTypeScanType(index int) reflect.Type

// RowsColumnTypeDatabaseTypeName may be implemented by [Rows]. It should return the database system type name without the length. Type names should be uppercase. Examples of returned types: "VARCHAR", "NVARCHAR", "VARCHAR2", "CHAR", "TEXT", "DECIMAL", "SMALLINT", "INT", "BIGINT", "BOOL", "[]BIGINT", "JSONB", "XML", "TIMESTAMP".
type RowsColumnTypeDatabaseTypeName struct{}

  // Column type database type name for `RowsColumnTypeDatabaseTypeName`. Returns `string`.
  func (v RowsColumnTypeDatabaseTypeName) ColumnTypeDatabaseTypeName(index int) string

// RowsColumnTypeLength may be implemented by [Rows]. It should return the length of the column type if the column is a variable length type. If the column is not a variable length type ok should return false. If length is not limited other than system limits, it should return [math.MaxInt64]. The following are examples of returned values for various types:
type RowsColumnTypeLength struct{}

  // Column type length for `RowsColumnTypeLength`. Returns `(length int64, ok bool)`.
  func (v RowsColumnTypeLength) ColumnTypeLength(index int) (length int64, ok bool)

// RowsColumnTypeNullable may be implemented by [Rows]. The nullable value should be true if it is known the column may be null, or false if the column is known to be not nullable. If the column nullability is unknown, ok should be false.
type RowsColumnTypeNullable struct{}

  // Column type nullable for `RowsColumnTypeNullable`. Returns `(nullable, ok bool)`.
  func (v RowsColumnTypeNullable) ColumnTypeNullable(index int) (nullable, ok bool)

// RowsColumnTypePrecisionScale may be implemented by [Rows]. It should return the precision and scale for decimal types. If not applicable, ok should be false. The following are examples of returned values for various types:
type RowsColumnTypePrecisionScale struct{}

  // Column type precision scale for `RowsColumnTypePrecisionScale`. Returns `(precision, scale int64, ok bool)`.
  func (v RowsColumnTypePrecisionScale) ColumnTypePrecisionScale(index int) (precision, scale int64, ok bool)

// Tx is a transaction.
type Tx struct{}

  // Commit for `Tx`. Check the returned error before using the result.
  func (v Tx) Commit() error

  // Rollback for `Tx`. Check the returned error before using the result.
  func (v Tx) Rollback() error

// RowsAffected implements [Result] for an INSERT or UPDATE operation which mutates a number of rows.
type RowsAffected struct{}

  // Returns `0, errors.New("LastInsertId is not supported by this driver")`.
  func (v RowsAffected) LastInsertId() (int64, error)

  // Returns `int64(v), nil`.
  func (v RowsAffected) RowsAffected() (int64, error)

// ResultNoRows is a pre-defined [Result] for drivers to return when a DDL command (such as a CREATE TABLE) succeeds. It returns an error for both LastInsertId and [RowsAffected].
var ResultNoRows noRows

// ValueConverter is the interface providing the ConvertValue method.
type ValueConverter struct{}

  // ConvertValue converts a value to a driver Value.
  func (v ValueConverter) ConvertValue(v any) (Value, error)

// Valuer is the interface providing the Value method.
type Valuer struct{}

  // Value returns a driver Value. Value must not panic.
  func (v Valuer) Value() (Value, error)

// Bool is a [ValueConverter] that converts input values to bool.
var Bool boolType

// Int32 is a [ValueConverter] that converts input values to int64, respecting the limits of an int32 value.
var Int32 int32Type

// String is a [ValueConverter] that converts its input to a string. If the value is already a string or []byte, it's unchanged. If the value is of another type, conversion to string is done with fmt.Sprintf("%v", v).
var String stringType

// Null is a type that implements [ValueConverter] by allowing nil values but otherwise delegating to another [ValueConverter].
type Null struct{}

  // Converter recorded by `Null`. Access this field on the driver package’s `Null` value.
  Converter ValueConverter

  // Convert value for `Null`. Check the returned error before using the result.
  func (v Null) ConvertValue(v any) (Value, error)

// NotNull is a type that implements [ValueConverter] by disallowing nil values but otherwise delegating to another [ValueConverter].
type NotNull struct{}

  // Converter recorded by `NotNull`. Access this field on the driver package’s `NotNull` value.
  Converter ValueConverter

  // Convert value for `NotNull`. Check the returned error before using the result.
  func (v NotNull) ConvertValue(v any) (Value, error)

// IsValue reports whether v is a valid [Value] parameter type.
func IsValue(v any) bool

// IsScanValue is equivalent to [IsValue]. It exists for compatibility.
func IsScanValue(v any) bool

// DefaultParameterConverter is the default implementation of [ValueConverter] that's used when a [Stmt] doesn't implement [ColumnConverter].
var DefaultParameterConverter defaultConverter
