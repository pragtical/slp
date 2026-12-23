<?php
// Declaration stubs generated with tools/update_php.php. Do not include.
// Adapted from the PHP Manual, PHP Documentation Group (CC BY 3.0). See LICENSE.

/**
 * Represents a connection between PHP and a database server.
 * @link https://www.php.net/manual/en/class.pdo.php
 */
class PDO
{
    /**
     * Whether to autocommit every single statement. Takes a value of type `bool`:
     * `true` to enable and `false` to disable. By default, `true`.
     * @var int
     */
    public const ATTR_AUTOCOMMIT = UNKNOWN;

    /**
     * Force column names to a specific case. Can take one of the following values:
     * @var int
     */
    public const ATTR_CASE = UNKNOWN;

    /**
     * This is a read only attribute; it will return information about the version
     * of the client libraries that the PDO driver is using.
     * @var int
     */
    public const ATTR_CLIENT_VERSION = UNKNOWN;

    /**
     * Ask `PDO::getAttribute()` for the current connection status. Availability depends
     * on the driver.
     * @var int
     */
    public const ATTR_CONNECTION_STATUS = UNKNOWN;

    /**
     * Selects the cursor type. PDO currently supports either `PDO::CURSOR_FWDONLY`
     * or `PDO::CURSOR_SCROLL`. Unless one has a need for scrollable cursors, one
     * should use the `PDO::CURSOR_FWDONLY` cursor mode.
     * @var int
     */
    public const ATTR_CURSOR = UNKNOWN;

    /**
     * Get or set the name to use for a cursor. Most useful when using scrollable
     * cursors and positioned updates.
     * @var int
     */
    public const ATTR_CURSOR_NAME = UNKNOWN;

    /**
     * Set the default fetch mode. A description of the modes and how to use them
     * is available in the `PDOStatement::fetch` documentation.
     * @var int
     */
    public const ATTR_DEFAULT_FETCH_MODE = UNKNOWN;

    /**
     * Sets the default string parameter type, which can be either
     * `PDO::PARAM_STR_NATL` or `PDO::PARAM_STR_CHAR`.
     * @var int
     */
    public const ATTR_DEFAULT_STR_PARAM = UNKNOWN;

    /**
     * Returns the name of the driver.
     * @var int
     */
    public const ATTR_DRIVER_NAME = UNKNOWN;

    /**
     * Whether enable or disable emulation of prepared statements. Some drivers do
     * not support prepared statements natively or have limited support for them.
     * If set to `true` PDO will always emulate prepared statements, otherwise PDO
     * will attempt to use native prepared statements.
     * @var int
     */
    public const ATTR_EMULATE_PREPARES = UNKNOWN;

    /**
     * Error reporting mode of PDO. Can take one of the following values:
     * @var int
     */
    public const ATTR_ERRMODE = UNKNOWN;

    /**
     * Prepend the containing catalog name to each column name returned in the
     * result set. The catalog name and column name are separated by a decimal (.)
     * character. Support of this attribute is at the driver level; it may not be
     * supported by the driver in use.
     * @var int
     */
    public const ATTR_FETCH_CATALOG_NAMES = UNKNOWN;

    /**
     * Prepend the containing table name to each column name returned in the result
     * set. The table name and column name are separated by a decimal (.)
     * character. Support of this attribute is at the driver level; it may not be
     * supported by the driver in use.
     * @var int
     */
    public const ATTR_FETCH_TABLE_NAMES = UNKNOWN;

    /**
     * Sets the maximum column name length.
     * @var int
     */
    public const ATTR_MAX_COLUMN_LEN = UNKNOWN;

    /**
     * Determines if and how `null` and empty strings should be converted. Can take
     * one of the following values:
     * @var int
     */
    public const ATTR_ORACLE_NULLS = UNKNOWN;

    /**
     * Request a persistent connection, rather than creating a new connection. See
     * Connections and Connection management for more information on this
     * attribute.
     * @var int
     */
    public const ATTR_PERSISTENT = UNKNOWN;

    /**
     * As of PHP 8.5.0, setting this attribute to `0` enables lazy (single-row)
     * fetching: rows are retrieved from the server one at a time as they are
     * fetched, instead of buffering the whole result set in memory before the
     * first `PDOStatement::fetch` call. This reduces memory usage for large result
     * sets.
     * @var int
     */
    public const ATTR_PREFETCH = UNKNOWN;

    /**
     * This is a read only attribute; it will return some meta information about
     * the database server to which PDO is connected.
     * @var int
     */
    public const ATTR_SERVER_INFO = UNKNOWN;

    /**
     * This is a read only attribute; it will return information about the version
     * of the database server to which PDO is connected.
     * @var int
     */
    public const ATTR_SERVER_VERSION = UNKNOWN;

    /**
     * Set user-supplied statement class derived from PDOStatement. Requires
     * `array(string classname, array(mixed constructor_args))`.
     * @var int
     */
    public const ATTR_STATEMENT_CLASS = UNKNOWN;

    /**
     * Controls whether fetched values (except `null`) are converted to strings.
     * Takes a value of type `bool`: `true` to enable and `false` to disable
     * (default). `null` values remain unchanged unless `PDO::ATTR_ORACLE_NULLS` is
     * set to `PDO::NULL_TO_STRING`.
     * @var int
     */
    public const ATTR_STRINGIFY_FETCHES = UNKNOWN;

    /**
     * Specifies the timeout duration in seconds. Takes a value of type `int`.
     * @var int
     */
    public const ATTR_TIMEOUT = UNKNOWN;

    /**
     * Force column names to lower case.
     * @var int
     */
    public const CASE_LOWER = UNKNOWN;

    /**
     * Leave column names as returned by the database driver.
     * @var int
     */
    public const CASE_NATURAL = UNKNOWN;

    /**
     * Force column names to upper case.
     * @var int
     */
    public const CASE_UPPER = UNKNOWN;

    /**
     * Create a `PDOStatement` object with a forward-only cursor. This is the
     * default cursor choice, as it is the fastest and most common data access
     * pattern in PHP.
     * @var int
     */
    public const CURSOR_FWDONLY = UNKNOWN;

    /**
     * Create a `PDOStatement` object with a scrollable cursor. Pass the
     * `PDO::FETCH_ORI_*` constants to control the rows fetched from the result
     * set.
     * @var int
     */
    public const CURSOR_SCROLL = UNKNOWN;

    /**
     * Throws `PDOException`s.
     * @var int
     */
    public const ERRMODE_EXCEPTION = UNKNOWN;

    /**
     * Only sets error codes.
     * @var int
     */
    public const ERRMODE_SILENT = UNKNOWN;

    /**
     * Raises `E_WARNING` diagnostics.
     * @var int
     */
    public const ERRMODE_WARNING = UNKNOWN;

    /**
     * Corresponds to SQLSTATE `'00000'`, meaning that the SQL statement was
     * successfully issued with no errors or warnings. This constant is a
     * convenience constant to help when checking `PDO::errorCode` or
     * `PDOStatement::errorCode` to determine if an error occurred.
     * @var string
     */
    public const ERR_NONE = UNKNOWN;

    /**
     * Return each row as an array keyed by column name. Duplicate names collapse to a
     * single entry.
     * @var int
     */
    public const FETCH_ASSOC = UNKNOWN;

    /**
     * Include both numeric offsets and column names in each returned row.
     * @var int
     */
    public const FETCH_BOTH = UNKNOWN;

    /**
     * Place the column values into variables previously associated with
     * `PDOStatement::bindColumn()`.
     * @var int
     */
    public const FETCH_BOUND = UNKNOWN;

    /**
     * Construct an instance of the requested class and map named columns to properties.
     * @var int
     */
    public const FETCH_CLASS = UNKNOWN;

    /**
     * Use the first column as the class name when hydrating rows with `FETCH_CLASS`.
     * @var int
     */
    public const FETCH_CLASSTYPE = UNKNOWN;

    /**
     * Return a single column from each row. Column numbers start at zero.
     * @var int
     */
    public const FETCH_COLUMN = UNKNOWN;

    /**
     * Use the fetch mode configured by `PDO::ATTR_DEFAULT_FETCH_MODE`.
     * @var int
     */
    public const FETCH_DEFAULT = UNKNOWN;

    /**
     * Pass each row as arguments to a callback supplied to `fetchAll()`.
     * @var int
     */
    public const FETCH_FUNC = UNKNOWN;

    /**
     * Group the remaining row values by the first column with `fetchAll()`.
     * @var int
     */
    public const FETCH_GROUP = UNKNOWN;

    /**
     * Populate the properties of the existing object supplied to `setFetchMode()`.
     * @var int
     */
    public const FETCH_INTO = UNKNOWN;

    /**
     * Build a key-value map from a two-column result. Duplicate keys overwrite earlier
     * entries.
     * @var int
     */
    public const FETCH_KEY_PAIR = UNKNOWN;

    /**
     * Fetch a `PDORow` that exposes columns by name or index on demand.
     * @var int
     */
    public const FETCH_LAZY = UNKNOWN;

    /**
     * Like `FETCH_ASSOC`, but retain duplicate column names as arrays of values.
     * @var int
     */
    public const FETCH_NAMED = UNKNOWN;

    /**
     * Fetch a numerically indexed row, starting at column zero.
     * @var int
     */
    public const FETCH_NUM = UNKNOWN;

    /**
     * Return an anonymous object with properties named after the columns.
     * @var int
     */
    public const FETCH_OBJ = UNKNOWN;

    /**
     * Fetch the requested row by row number from the result set. Valid only for
     * scrollable cursors.
     * @var int
     */
    public const FETCH_ORI_ABS = UNKNOWN;

    /**
     * Fetch the first row in the result set. Valid only for scrollable cursors.
     * @var int
     */
    public const FETCH_ORI_FIRST = UNKNOWN;

    /**
     * Fetch the last row in the result set. Valid only for scrollable cursors.
     * @var int
     */
    public const FETCH_ORI_LAST = UNKNOWN;

    /**
     * Fetch the next row in the result set. Valid only for scrollable cursors.
     * @var int
     */
    public const FETCH_ORI_NEXT = UNKNOWN;

    /**
     * Fetch the previous row in the result set. Valid only for scrollable cursors.
     * @var int
     */
    public const FETCH_ORI_PRIOR = UNKNOWN;

    /**
     * Fetch the requested row by relative position from the current position of
     * the cursor in the result set. Valid only for scrollable cursors.
     * @var int
     */
    public const FETCH_ORI_REL = UNKNOWN;

    /**
     * Run the class constructor before populating its properties from the result row.
     * @var int
     */
    public const FETCH_PROPS_LATE = UNKNOWN;

    /**
     * Legacy flag for `FETCH_CLASS` using a serialized column. Deprecated since PHP 8.1.
     * @var int
     */
    public const FETCH_SERIALIZE = UNKNOWN;

    /**
     * Index rows by the first column. Use distinct values to avoid losing rows with
     * repeated keys.
     * @var int
     */
    public const FETCH_UNIQUE = UNKNOWN;

    /**
     * Empty strings get converted to `null`.
     * @var int
     */
    public const NULL_EMPTY_STRING = UNKNOWN;

    /**
     * No conversion takes place.
     * @var int
     */
    public const NULL_NATURAL = UNKNOWN;

    /**
     * `null` gets converted to an empty string.
     * @var int
     */
    public const NULL_TO_STRING = UNKNOWN;

    /**
     * Represents a boolean data type.
     * @var int
     */
    public const PARAM_BOOL = UNKNOWN;

    /**
     * Allocation event
     * @var int
     */
    public const PARAM_EVT_ALLOC = UNKNOWN;

    /**
     * Event triggered subsequent to execution of a prepared statement.
     * @var int
     */
    public const PARAM_EVT_EXEC_POST = UNKNOWN;

    /**
     * Event triggered prior to execution of a prepared statement.
     * @var int
     */
    public const PARAM_EVT_EXEC_PRE = UNKNOWN;

    /**
     * Event triggered subsequent to fetching a result from a resultset.
     * @var int
     */
    public const PARAM_EVT_FETCH_POST = UNKNOWN;

    /**
     * Event triggered prior to fetching a result from a resultset.
     * @var int
     */
    public const PARAM_EVT_FETCH_PRE = UNKNOWN;

    /**
     * Deallocation event
     * @var int
     */
    public const PARAM_EVT_FREE = UNKNOWN;

    /**
     * Event triggered during bound parameter registration allowing the driver to
     * normalize the parameter name.
     * @var int
     */
    public const PARAM_EVT_NORMALIZE = UNKNOWN;

    /**
     * Specifies that the parameter is an INOUT parameter for a stored procedure.
     * This constant must be bitwise-ORed with one of the `PDO::PARAM_*` constants.
     * @var int
     */
    public const PARAM_INPUT_OUTPUT = UNKNOWN;

    /**
     * Represents the SQL INTEGER data type.
     * @var int
     */
    public const PARAM_INT = UNKNOWN;

    /**
     * Represents the SQL large object data type.
     * @var int
     */
    public const PARAM_LOB = UNKNOWN;

    /**
     * Represents the SQL NULL data type.
     * @var int
     */
    public const PARAM_NULL = UNKNOWN;

    /**
     * Represents a recordset type. Not currently supported by any drivers.
     * @var int
     */
    public const PARAM_STMT = UNKNOWN;

    /**
     * Represents the SQL CHAR, VARCHAR, or other string data type.
     * @var int
     */
    public const PARAM_STR = UNKNOWN;

    /**
     * Flag to denote a string uses the regular character set.
     * @var int
     */
    public const PARAM_STR_CHAR = UNKNOWN;

    /**
     * Flag to denote a string uses the national character set.
     * @var int
     */
    public const PARAM_STR_NATL = UNKNOWN;

    /**
     * Creates a PDO instance representing a connection to a database
     * @param string $dsn The Data Source Name, or DSN, contains the information required to connect
     *     to the database.
     * @param ?string $username The user name for the DSN string. This parameter is optional for some
     *     PDO drivers.
     * @param ?string $password The password for the DSN string. This parameter is optional for some
     *     PDO drivers.
     * @param ?array $options A key=>value array of driver-specific connection options.
     * @link https://www.php.net/manual/en/pdo.construct.php
     */
    public function __construct(string $dsn, ?string $username = NULL, ?string $password = NULL, ?array $options = NULL) {}

    /**
     * Initiates a transaction
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdo.begintransaction.php
     */
    public function beginTransaction(): bool {}

    /**
     * Commits a transaction
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdo.commit.php
     */
    public function commit(): bool {}

    /**
     * Connect to a database and return a PDO subclass for drivers that support it
     * @return static Returns an instance of a `PDO` subclass for the corresponding PDO driver if it
     *     exists, or a generic `PDO` instance.
     * @link https://www.php.net/manual/en/pdo.connect.php
     */
    public static function connect(string $dsn, ?string $username = NULL, ?string $password = NULL, ?array $options = NULL): static {}

    /**
     * Fetch the SQLSTATE associated with the last operation on the database handle
     * @return ?string Returns an SQLSTATE, a five-character alphanumeric identifier defined in the
     *     ANSI SQL-92 standard. Briefly, an SQLSTATE consists of a two-character class value followed by
     *     a three-character subclass value. A class value of 01 indicates a warning and is accompanied by
     *     a return code of SQL_SUCCESS_WITH_INFO.
     * @link https://www.php.net/manual/en/pdo.errorcode.php
     */
    public function errorCode(): ?string {}

    /**
     * Fetch extended error information associated with the last operation on the database handle
     * @return array `PDO::errorInfo` returns an array of error information about the last operation
     *     performed by this database handle. The array consists of at least the following fields: Element
     *     Information 0 SQLSTATE error code (a five-character alphanumeric identifier defined in the ANSI
     *     SQL standard). 1 Driver-specific error code.
     * @link https://www.php.net/manual/en/pdo.errorinfo.php
     */
    public function errorInfo(): array {}

    /**
     * Execute an SQL statement and return the number of affected rows
     * @param string $statement The SQL statement to prepare and execute.
     * @return int|false `PDO::exec` returns the number of rows that were modified or deleted by the
     *     SQL statement you issued. If no rows were affected, `PDO::exec` returns `0`.
     * @link https://www.php.net/manual/en/pdo.exec.php
     */
    public function exec(string $statement): int|false {}

    /**
     * Retrieve a database connection attribute
     * @param int $attribute One of the `PDO::ATTR_*` constants.
     * @return mixed Returns the value of the requested attribute, or `false` on failure.
     * @link https://www.php.net/manual/en/pdo.getattribute.php
     */
    public function getAttribute(int $attribute): mixed {}

    /**
     * Return an array of available PDO drivers
     * @return array `PDO::getAvailableDrivers` returns an array of PDO driver names. If no drivers
     *     are available, it returns an empty array.
     * @link https://www.php.net/manual/en/pdo.getavailabledrivers.php
     */
    public static function getAvailableDrivers(): array {}

    /**
     * Checks if inside a transaction
     * @return bool Returns `true` if a transaction is currently active, and `false` if not.
     * @link https://www.php.net/manual/en/pdo.intransaction.php
     */
    public function inTransaction(): bool {}

    /**
     * Returns the ID of the last inserted row or sequence value
     * @param ?string $name Name of the sequence object from which the ID should be returned.
     * @return string|false If a sequence name was not specified for the `name` parameter,
     *     `PDO::lastInsertId` returns a string representing the row ID of the last row that was inserted
     *     into the database.
     * @link https://www.php.net/manual/en/pdo.lastinsertid.php
     */
    public function lastInsertId(?string $name = NULL): string|false {}

    /**
     * Prepares a statement for execution and returns a statement object
     * @param string $query This must be a valid SQL statement template for the target database
     *     server.
     * @param array $options This array holds one or more key=>value pairs to set attribute values for
     *     the PDOStatement object that this method returns. You would most commonly use this to set the
     *     `PDO::ATTR_CURSOR` value to `PDO::CURSOR_SCROLL` to request a scrollable cursor.
     * @return PDOStatement|false If the database server successfully prepares the statement,
     *     `PDO::prepare` returns a `PDOStatement` object. If the database server cannot successfully
     *     prepare the statement, `PDO::prepare` returns `false` or emits `PDOException` (depending on
     *     error handling).
     * @link https://www.php.net/manual/en/pdo.prepare.php
     */
    public function prepare(string $query, array $options = []): PDOStatement|false {}

    /**
     * Prepares and executes an SQL statement without placeholders
     * @param string $query The SQL statement to prepare and execute.
     * @param ?int $fetchMode The default fetch mode for the returned `PDOStatement`. It must be one
     *     of the `PDO::FETCH_*` constants.
     * @return PDOStatement|false Returns a `PDOStatement` objectReturns false on failure..
     * @link https://www.php.net/manual/en/pdo.query.php
     */
    public function query(string $query, ?int $fetchMode = NULL, mixed ...$fetchModeArgs): PDOStatement|false {}

    /**
     * Quotes a string for use in a query
     * @param string $string The string to be quoted.
     * @param int $type Provides a hint as to the type of data for drivers that have alternate quoting
     *     styles. For example `PDO_PARAM_LOB` will tell the driver to escape binary data.
     * @return string|false Returns a quoted string that is theoretically safe to pass into an SQL
     *     statement. Returns `false` if the driver does not support quoting in this way.
     * @link https://www.php.net/manual/en/pdo.quote.php
     */
    public function quote(string $string, int $type = PDO::PARAM_STR): string|false {}

    /**
     * Rolls back a transaction
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdo.rollback.php
     */
    public function rollBack(): bool {}

    /**
     * Set an attribute
     * @param int $attribute The attribute to modify.
     * @param mixed $value The value to set the `attribute`, might require a specific type depending
     *     on the attribute.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdo.setattribute.php
     */
    public function setAttribute(int $attribute, mixed $value): bool {}
}

/**
 * Reports a database error. Inspect `errorInfo` for the SQLSTATE and driver-specific
 * details.
 * @link https://www.php.net/manual/en/class.pdoexception.php
 */
class PDOException extends RuntimeException
{
    /**
     * Corresponds to `PDO::errorInfo` or `PDOStatement::errorInfo`
     * @var ?array
     */
    public $errorInfo;
}

/**
 * Represents a row from a result set returned by `PDOStatement::fetch` called with
 *     `PDO::FETCH_LAZY` fetch mode.
 * @link https://www.php.net/manual/en/class.pdorow.php
 */
class PDORow
{
    /**
     * Query string used by the `PDOStatement` that returned the `PDORow` object.
     * @var string
     */
    public $queryString;
}

/**
 * Represents a prepared statement and, after the statement is executed, an associated result set.
 * @link https://www.php.net/manual/en/class.pdostatement.php
 */
class PDOStatement
{
    /**
     * Used query string.
     * @var string
     */
    public $queryString;

    /**
     * Bind a column to a PHP variable
     * @param string|int $column Number of the column (1-indexed) or name of the column in the result
     *     set. If using the column name, be aware that the name should match the case of the column, as
     *     returned by the driver.
     * @param mixed $var Name of the PHP variable to which the column will be bound.
     * @param int $type Data type of the parameter, specified by the `PDO::PARAM_*` constants.
     * @param int $maxLength A hint for pre-allocation.
     * @param mixed $driverOptions Optional parameter(s) for the driver.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdostatement.bindcolumn.php
     */
    public function bindColumn(string|int $column, mixed &$var, int $type = PDO::PARAM_STR, int $maxLength = 0, mixed $driverOptions = NULL): bool {}

    /**
     * Binds a parameter to the specified variable name
     * @param string|int $param Parameter identifier. For a prepared statement using named
     *     placeholders, this will be a parameter name of the form `:name`. For a prepared statement using
     *     question mark placeholders, this will be the 1-indexed position of the parameter.
     * @param mixed $var Name of the PHP variable to bind to the SQL statement parameter.
     * @param int $type Explicit data type for the parameter using the `PDO::PARAM_*` constants. To
     *     return an INOUT parameter from a stored procedure, use the bitwise OR operator to set the
     *     `PDO::PARAM_INPUT_OUTPUT` bits for the `type` parameter.
     * @param int $maxLength Length of the data type. To indicate that a parameter is an OUT parameter
     *     from a stored procedure, you must explicitly set the length. Meaningful only when `type`
     *     parameter is `PDO::PARAM_INPUT_OUTPUT`.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdostatement.bindparam.php
     */
    public function bindParam(string|int $param, mixed &$var, int $type = PDO::PARAM_STR, int $maxLength = 0, mixed $driverOptions = NULL): bool {}

    /**
     * Binds a value to a parameter
     * @param string|int $param Parameter identifier. For a prepared statement using named
     *     placeholders, this will be a parameter name of the form `:name`. For a prepared statement using
     *     question mark placeholders, this will be the 1-indexed position of the parameter.
     * @param mixed $value The value to bind to the parameter.
     * @param int $type Explicit data type for the parameter using the `PDO::PARAM_*` constants.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdostatement.bindvalue.php
     */
    public function bindValue(string|int $param, mixed $value, int $type = PDO::PARAM_STR): bool {}

    /**
     * Closes the cursor, enabling the statement to be executed again
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdostatement.closecursor.php
     */
    public function closeCursor(): bool {}

    /**
     * Returns the number of columns in the result set
     * @return int Returns the number of columns in the result set represented by the PDOStatement
     *     object, even if the result set is empty. If there is no result set, `PDOStatement::columnCount`
     *     returns `0`.
     * @link https://www.php.net/manual/en/pdostatement.columncount.php
     */
    public function columnCount(): int {}

    /**
     * Dump an SQL prepared command
     * @return ?bool Returns `null`, or `false` in case of an error.
     * @link https://www.php.net/manual/en/pdostatement.debugdumpparams.php
     */
    public function debugDumpParams(): ?bool {}

    /**
     * Fetch the SQLSTATE associated with the last operation on the statement handle
     * @return ?string Identical to `PDO::errorCode`, except that `PDOStatement::errorCode` only
     *     retrieves error codes for operations performed with PDOStatement objects.
     * @link https://www.php.net/manual/en/pdostatement.errorcode.php
     */
    public function errorCode(): ?string {}

    /**
     * Fetch extended error information associated with the last operation on the statement handle
     * @return array `PDOStatement::errorInfo` returns an array of error information about the last
     *     operation performed by this statement handle. The array consists of at least the following
     *     fields: Element Information 0 SQLSTATE error code (a five-character alphanumeric identifier
     *     defined in the ANSI SQL standard).
     * @link https://www.php.net/manual/en/pdostatement.errorinfo.php
     */
    public function errorInfo(): array {}

    /**
     * Executes a prepared statement
     * @param ?array $params An array of values with as many elements as there are bound parameters in
     *     the SQL statement being executed. All values are treated as `PDO::PARAM_STR`.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdostatement.execute.php
     */
    public function execute(?array $params = NULL): bool {}

    /**
     * Fetches the next row from a result set
     * @param int $mode Controls how the next row will be returned to the caller. This value must be
     *     one of the `PDO::FETCH_*` constants, defaulting to value of `PDO::ATTR_DEFAULT_FETCH_MODE`
     *     (which defaults to `PDO::FETCH_BOTH`). `PDO::FETCH_ASSOC`: returns an array indexed by column
     *     name as returned in the result set.
     * @param int $cursorOrientation For a `PDOStatement` object representing a scrollable cursor,
     *     this value determines which row will be returned to the caller. This value must be one of the
     *     `PDO::FETCH_ORI_*` constants, defaulting to `PDO::FETCH_ORI_NEXT`.
     * @param int $cursorOffset If the value of the `cursorOrientation` parameter is
     *     `PDO::FETCH_ORI_ABS`, this value specifies the absolute number of the row in the result set
     *     that shall be fetched.
     * @return mixed The return value of this function on success depends on the fetch type. In all
     *     cases, `false` is returned on failure or if there are no more rows.
     * @link https://www.php.net/manual/en/pdostatement.fetch.php
     */
    public function fetch(int $mode = PDO::FETCH_DEFAULT, int $cursorOrientation = PDO::FETCH_ORI_NEXT, int $cursorOffset = 0): mixed {}

    /**
     * Fetches the remaining rows from a result set
     * @param int $mode Controls the contents of the returned array as documented in
     *     `PDOStatement::fetch`. Defaults to value of `PDO::ATTR_DEFAULT_FETCH_MODE` (which defaults to
     *     `PDO::FETCH_BOTH`)
     * @return array `PDOStatement::fetchAll` returns an array containing all of the remaining rows in
     *     the result set. The array represents each row as either an array of column values or an object
     *     with properties corresponding to each column name. An empty array is returned if there are zero
     *     results to fetch.
     * @link https://www.php.net/manual/en/pdostatement.fetchall.php
     */
    public function fetchAll(int $mode = PDO::FETCH_DEFAULT, mixed ...$args): array {}

    /**
     * Returns a single column from the next row of a result set
     * @param int $column 0-indexed number of the column you wish to retrieve from the row. If no
     *     value is supplied, `PDOStatement::fetchColumn` fetches the first column.
     * @return mixed `PDOStatement::fetchColumn` returns a single column from the next row of a result
     *     set or `false` if there are no more rows.
     * @link https://www.php.net/manual/en/pdostatement.fetchcolumn.php
     */
    public function fetchColumn(int $column = 0): mixed {}

    /**
     * Fetches the next row and returns it as an object
     * @param ?string $class Name of the created class.
     * @param array $constructorArgs Elements of this array are passed to the constructor.
     * @return object|false Returns an instance of the required class with property names that
     *     correspond to the column names Returns false on failure..
     * @link https://www.php.net/manual/en/pdostatement.fetchobject.php
     */
    public function fetchObject(?string $class = 'stdClass', array $constructorArgs = []): object|false {}

    /**
     * Retrieve a statement attribute
     * @param int $name The attribute to query.
     * @return mixed Returns the attribute value.
     * @link https://www.php.net/manual/en/pdostatement.getattribute.php
     */
    public function getAttribute(int $name): mixed {}

    /**
     * Returns metadata for a column in a result set
     * @param int $column The 0-indexed column in the result set.
     * @return array|false Returns an associative array containing the following values representing
     *     the metadata for a single column:
     * @link https://www.php.net/manual/en/pdostatement.getcolumnmeta.php
     */
    public function getColumnMeta(int $column): array|false {}

    /**
     * Gets result set iterator
     * @link https://www.php.net/manual/en/pdostatement.getiterator.php
     */
    public function getIterator(): Iterator {}

    /**
     * Advances to the next rowset in a multi-rowset statement handle
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdostatement.nextrowset.php
     */
    public function nextRowset(): bool {}

    /**
     * Returns the number of rows affected by the last SQL statement
     * @return int Returns the number of rows.
     * @link https://www.php.net/manual/en/pdostatement.rowcount.php
     */
    public function rowCount(): int {}

    /**
     * Set a statement attribute
     * @param int $attribute The attribute to modify.
     * @param mixed $value The value to set the `attribute`, might require a specific type depending
     *     on the attribute.
     * @return bool Returns true on success or false on failure.
     * @link https://www.php.net/manual/en/pdostatement.setattribute.php
     */
    public function setAttribute(int $attribute, mixed $value): bool {}

    /**
     * Set the default fetch mode for this statement
     * @param int $mode The fetch mode must be one of the `PDO::FETCH_*` constants.
     * @link https://www.php.net/manual/en/pdostatement.setfetchmode.php
     */
    public function setFetchMode(int $mode, mixed ...$args): true {}
}

/**
 * Return an array of available PDO drivers
 * @return array `PDO::getAvailableDrivers` returns an array of PDO driver names. If no drivers
 *     are available, it returns an empty array.
 * @link https://www.php.net/manual/en/pdo.getavailabledrivers.php
 */
function pdo_drivers(): array {}
