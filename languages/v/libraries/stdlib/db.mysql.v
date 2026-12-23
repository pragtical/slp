// The db.mysql module can be used to develop software that connects to the popular open source MySQL or MariaDB database servers.
module mysql
  // Refresh binary log in `db.mysql`, defined as `u32(0x400)`.
  pub const refresh_binary_log
  // Refresh engine log in `db.mysql`, defined as `u32(0x200)`.
  pub const refresh_engine_log
  // Refresh error log in `db.mysql`, defined as `u32(0x100)`.
  pub const refresh_error_log
  // Refresh fast in `db.mysql`, defined as `u32(0x8000)`.
  pub const refresh_fast
  // Refresh for export in `db.mysql`, defined as `u32(0x100000)`.
  pub const refresh_for_export
  // Refresh general log in `db.mysql`, defined as `u32(0x1000)`.
  pub const refresh_general_log

  // MySQL refresh flags.
  // Docs: https://dev.mysql.com/doc/c-api/8.0/en/mysql-refresh.html
  // /usr/include/mysql/mysql_com.h
  pub const refresh_grant
  // Refresh hosts in `db.mysql`, defined as `u32(0x8)`.
  pub const refresh_hosts
  // Refresh log in `db.mysql`, defined as `u32(0x2)`.
  pub const refresh_log
  // Refresh master in `db.mysql`, defined as `u32(0x80)`.
  pub const refresh_master
  // Refresh optimizer costs in `db.mysql`, defined as `u32(0x200000)`.
  pub const refresh_optimizer_costs
  // Refresh persist in `db.mysql`, defined as `u32(0x400000)`.
  pub const refresh_persist
  // Refresh read lock in `db.mysql`, defined as `u32(0x4000)`.
  pub const refresh_read_lock
  // Refresh relay log in `db.mysql`, defined as `u32(0x800)`.
  pub const refresh_relay_log
  // Refresh replica in `db.mysql`, defined as `u32(0x40)`.
  pub const refresh_replica

  // same as refresh_replica
  pub const refresh_slave
  // Refresh slow log in `db.mysql`, defined as `u32(0x2000)`.
  pub const refresh_slow_log
  // Refresh status in `db.mysql`, defined as `u32(0x10)`.
  pub const refresh_status
  // Refresh tables in `db.mysql`, defined as `u32(0x4)`.
  pub const refresh_tables
  // Refresh threads in `db.mysql`, defined as `u32(0x20)`.
  pub const refresh_threads
  // Refresh user resources in `db.mysql`, defined as `u32(0x80000)`.
  pub const refresh_user_resources

  // Values for the capabilities flag bitmask used by the MySQL protocol.
  // See more on https://dev.mysql.com/doc/dev/mysql-server/latest/group__group__cs__capabilities__flags.html#details
  pub enum ConnectionFlag

  // FieldType is a list of all supported MYSQL field types.
  pub enum FieldType
  // Select one of the my SQL transaction level alternatives in `db.mysql`. Pass to `mysql.DB.set_transaction_level()`.
  pub enum MySQLTransactionLevel

  // SslMode mirrors the values of the C `enum mysql_ssl_mode`, used with
  // `MYSQL_OPT_SSL_MODE`. Use `.unset` to leave the option untouched, in which
  // case the underlying libmysqlclient default applies (typically `.preferred`).
  pub enum SslMode

  // connection_user returns the configured username, accepting both `user` and `username`.
  pub fn (s Config) connection_user() !string

  // acquire gets a connection from the pool
  pub fn (s ConnectionPool) acquire() !DB

  // close closes all connections in the pool.
  pub fn (s ConnectionPool) close()

  // release returns a connection back to the pool.
  pub fn (s ConnectionPool) release(conn DB)

  // affected_rows returns the number of rows changed, deleted,
  // or inserted by the last statement if it was an `UPDATE`, `DELETE`, or `INSERT`.
  pub fn (s DB) affected_rows() u64

  // autocommit turns on/off the auto-committing mode for the connection.
  // When it is on, then each query is committed right away.
  pub fn (s DB) autocommit(mode bool) !

  // begin begins a new transaction.
  pub fn (s DB) begin(param MySQLTransactionParam) !

  // change_user changes the mysql user for the connection.
  // Passing an empty string for the `dbname` parameter, resultsg in only changing
  // the user and not changing the default database for the connection.
  pub fn (s DB) change_user(username string, password string, dbname string) !bool

  // close closes the connection.
  pub fn (s DB) close() !

  // commit commits the current transaction.
  pub fn (s DB) commit() !

  // create is used internally by V's ORM for processing table creation queries (DDL)
  pub fn (s DB) create(table orm.Table, fields []orm.TableField) !

  // delete is used internally by V's ORM for processing `DELETE ` queries
  pub fn (s DB) delete(table orm.Table, where orm.QueryData) !

  // drop is used internally by V's ORM for processing table destroying queries (DDL)
  pub fn (s DB) drop(table orm.Table) !

  // dump_debug_info instructs the server to write debugging information
  // to the error log. The connected user must have the `SUPER` privilege.
  pub fn (s DB) dump_debug_info() !bool

  // escape_string creates a legal SQL string for use in an SQL statement.
  // The `s` argument is encoded to produce an escaped SQL string,
  // taking into account the current character set of the connection.
  pub fn (s DB) escape_string(s string) string

  // exec executes the `query` on the given `db`, and returns an array of all the results, or an error on failure
  pub fn (s DB) exec(query string) ![]Row

  // exec_multi executes a multi-statement `query` against the server and
  // returns one entry per executed statement, in execution order. Statements
  // that produce a result set (e.g. `SELECT`) contribute their rows; statements
  // that do not (e.g. `INSERT`, `UPDATE`) contribute an empty `[]Row`.
  //
  // Use this with connections opened using `ConnectionFlag.client_multi_statements`
  // so that the connection is fully drained and remains usable for subsequent
  // queries. All intermediate result sets are freed automatically.
  pub fn (s DB) exec_multi(query string) ![][]Row

  // exec_none executes the `query` on the given `db`, and returns the integer MySQL result code
  // Use it, in case you don't expect any row results, but still want a result code.
  // e.g. for queries like these: INSERT INTO ... VALUES (...)
  pub fn (s DB) exec_none(query string) int

  // exec_one executes the `query` on the given `db`, and returns either the first row from the result, if the query was successful, or an error
  pub fn (s DB) exec_one(query string) !Row

  // exec_param executes the `query` with one parameter provided as an `?` in the query
  // It returns either the full result set, or an error on failure
  pub fn (s DB) exec_param(query string, param string) ![]Row

  // exec_param2 executes the `query` with two parameters provided as `?` placeholders.
  pub fn (s DB) exec_param2(query string, param string, param2 string) ![]Row

  // exec_param_many executes the `query` with parameters provided as `?`'s in the query
  // It returns either the full result set, or an error on failure
  pub fn (s DB) exec_param_many(query string, params []string) ![]Row

  // exec_param_many_result executes the `query` with parameters provided as `?`'s,
  // returning rows and their column names.
  pub fn (s DB) exec_param_many_result(query string, params []string) !RowSet

  // execute runs a raw SQL query and returns result rows as driver-agnostic orm.Row values,
  // with column names populated from the result metadata.
  pub fn (s DB) execute(query string) ![]orm.Row

  // get_host_info returns a string describing the type of connection in use,
  // including the server host name.
  pub fn (s DB) get_host_info() string

  // get_option returns the value of an option, settable by `set_option`.
  // https://dev.mysql.com/doc/c-api/5.7/en/mysql-get-option.html
  pub fn (s DB) get_option(option_type int) !voidptr

  // get_server_info returns a string representing the MySQL server version.
  // For example, `8.0.24`.
  pub fn (s DB) get_server_info() string

  // get_server_version returns an integer, representing the MySQL server
  // version. The value has the format `XYYZZ` where `X` is the major version,
  // `YY` is the release level (or minor version), and `ZZ` is the sub-version
  // within the release level. For example, `8.0.24` is returned as `80024`.
  pub fn (s DB) get_server_version() u64

  // info returns information about the most recently executed query.
  // See more on https://dev.mysql.com/doc/c-api/8.0/en/mysql-info.html
  pub fn (s DB) info() string

  // init_stmt creates a new statement, given the `query`.
  pub fn (s DB) init_stmt(query string) Stmt

  // insert is used internally by V's ORM for processing `INSERT ` queries
  pub fn (s DB) insert(table orm.Table, data orm.QueryData) !

  // last_id is used internally by V's ORM for post-processing `INSERT ` queries
  pub fn (s DB) last_id() int

  // more_results reports whether more result sets are available from the most
  // recently executed multi-statement query (issued with
  // `ConnectionFlag.client_multi_statements`). Pair it with `next_result()` to
  // drain pending result sets; otherwise the connection is left in a
  // "Commands out of sync" state and cannot run further statements.
  pub fn (s DB) more_results() bool

  // next_result advances the connection to the next result set of a
  // multi-statement query. It returns `true` if another result set is now
  // available (and can be read with `store_result()`/`Result.rows()`), `false`
  // if there are no more result sets, and an error if the server reported one.
  //
  // Any previous result set must be freed (via `Result.free()` or by consuming
  // it with `Result.rows()` and then `Result.free()`) before calling
  // `next_result()`. The high-level `exec_multi()` handles this automatically.
  pub fn (s DB) next_result() !bool

  // orm_begin starts a transaction for ORM helpers.
  pub fn (s DB) orm_begin() !

  // orm_commit commits a transaction for ORM helpers.
  pub fn (s DB) orm_commit() !

  // orm_release_savepoint releases a savepoint for ORM helpers.
  pub fn (s DB) orm_release_savepoint(name string) !

  // orm_rollback rolls back a transaction for ORM helpers.
  pub fn (s DB) orm_rollback() !

  // orm_rollback_to rolls back to a savepoint for ORM helpers.
  pub fn (s DB) orm_rollback_to(name string) !

  // orm_savepoint creates a savepoint for ORM helpers.
  pub fn (s DB) orm_savepoint(name string) !

  // ping pings a server connection, or tries to reconnect if the connection
  // has gone down.
  pub fn (s DB) ping() !bool

  // prepare takes in a query string, returning a StmtHandle
  // that can then be used to execute the query as many times
  // as needed, which must be closed manually by the user
  // Placeholders are represented by `?`
  pub fn (s DB) prepare(query string) !StmtHandle

  // prepare_stream prepares a one-shot statement for streaming. Call execute,
  // read rows with next_batch, and close it if it is not read to exhaustion.
  pub fn (s DB) prepare_stream(query string) !StreamStmt

  // query executes the SQL statement pointed to by the string `q`.
  // It cannot be used for statements that contain binary data;
  // Use `real_query()` instead.
  //
  // When the connection was opened with `ConnectionFlag.client_multi_statements`
  // and `q` contains more than one statement, only the first result set is
  // returned; the server queues the remaining statements and they will only
  // finish executing as the client drains them with `next_result()`. Use
  // `exec_multi()` to run multi-statement queries to completion.
  pub fn (s DB) query(q string) !Result

  // query_stream executes `query` and returns an unbuffered result. Unlike
  // `query`, rows are read directly from the server instead of being buffered by
  // the client. The caller must close the result if it is not read to exhaustion.
  pub fn (s DB) query_stream(query string) !StreamResult

  // real_query makes an SQL query and receive the results.
  // `real_query()` can be used for statements containing binary data.
  // (Binary data may contain the `\0` character, which `query()`
  // interprets as the end of the statement string). In addition,
  // `real_query()` is faster than `query()`.
  //
  // When the connection was opened with `ConnectionFlag.client_multi_statements`
  // and `q` contains more than one statement, only the first result set is
  // returned; the server queues the remaining statements and they will only
  // finish executing as the client drains them with `next_result()`. Use
  // `exec_multi()` to run multi-statement queries to completion.
  pub fn (s DB) real_query(q string) !Result

  // refresh flush the tables or caches, or resets replication server
  // information. The connected user must have the `RELOAD` privilege.
  pub fn (s DB) refresh(options u32) !bool

  // release_savepoint releases a specified savepoint.
  pub fn (s DB) release_savepoint(savepoint string) !

  // reset resets the connection, and clear the session state.
  pub fn (s DB) reset() !

  // rollback rollbacks the current transaction.
  pub fn (s DB) rollback() !

  // rollback_to rollbacks to a specified savepoint.
  pub fn (s DB) rollback_to(savepoint string) !

  // savepoint create a new savepoint.
  pub fn (s DB) savepoint(savepoint string) !

  // select is used internally by V's ORM for processing `SELECT ` queries.
  pub fn (s DB) select(config orm.SelectConfig, data orm.QueryData, where orm.QueryData) ![][]orm.Primitive

  // select_db causes the database specified by `db` to become
  // the default (current) database on the connection specified by mysql.
  pub fn (s DB) select_db(dbname string) !bool

  // set_option sets extra connect options that affect the behavior of
  // a connection. This function may be called multiple times to set several
  // options. To retrieve the current values for an option, use `get_option()`.
  pub fn (s DB) set_option(option_type int, val voidptr)

  // set_transaction_level set level for the transaction
  pub fn (s DB) set_transaction_level(level MySQLTransactionLevel) !

  // store_result reads the result of the current statement into a `Result`,
  // which the caller is responsible for freeing (via `Result.free()`). This is
  // useful in combination with `next_result()` for iterating over result sets
  // of a multi-statement query started by `query()` or `real_query()`.
  // If the current statement did not produce a result set (e.g. an `INSERT`),
  // the returned `Result` has a `nil` inner pointer.
  // Returns an error if the server reported one.
  pub fn (s DB) store_result() !Result

  // tables returns a list of the names of the tables in the current database,
  // that match the simple regular expression specified by the `wildcard` parameter.
  // The `wildcard` parameter may contain the wildcard characters `%` or `_`.
  // If an empty string is passed, it will return all tables.
  // Calling `tables()` is similar to executing query `SHOW TABLES [LIKE wildcard]`.
  pub fn (s DB) tables(wildcard string) ![]string

  // update is used internally by V's ORM for processing `UPDATE ` queries
  pub fn (s DB) update(table orm.Table, data orm.QueryData, where orm.QueryData) !

  // use_result discards a pending unbuffered result after a low-level query.
  // Use query_stream to execute a query and read its unbuffered rows safely.
  pub fn (s DB) use_result()

  // validate pings a server connection, or tries to reconnect if the connection
  // has gone down.
  pub fn (s DB) validate() !bool

  // str serializes the field.
  pub fn (s Field) str() string

  // get_len returns the length in bytes, for the given field type `f`.
  // Should be deleted after the `time` type reimplementation.
  pub fn (s FieldType) get_len() u32

  // str returns a text representation of the field type `f`.
  pub fn (s FieldType) str() string

  // val returns the value at `index`, flattening SQL NULL to an empty string.
  pub fn (s NullableRow) val(index int) string

  // val_opt returns the raw optional value at `index`.
  pub fn (s NullableRow) val_opt(index int) ?string

  // values returns all row values, flattening SQL NULL to empty strings.
  pub fn (s NullableRow) values() []string

  // fetch_row fetches the next row from a result.
  pub fn (s Result) fetch_row() &charptr

  // field_names returns the column names for this result set.
  pub fn (s Result) field_names() []string

  // fields returns an array of fields/columns.
  // The definitions apply primarily for columns of results,
  // such as those produced by `SELECT` statements.
  pub fn (s Result) fields() []Field

  // free frees the memory used by a result.
  pub fn (s Result) free()

  // maps returns an array of maps, each containing a set of
  // field name: field value pairs.
  pub fn (s Result) maps() []map[string]string

  // n_fields returns the number of columns from a result.
  pub fn (s Result) n_fields() int

  // n_rows returns the number of rows from a result.
  pub fn (s Result) n_rows() u64

  // rows returns array of rows, each containing an array of values,
  // one for each column.
  pub fn (s Result) rows() []Row

  // val returns the value at `index`.
  pub fn (s Row) val(index int) string

  // values returns all row values.
  pub fn (s Row) values() []string

  // bind binds a single value pointed by `buffer`, to the statement `stmt`. The buffer length must be passed as well in `buf_len`.
  // Note: it is more convenient to use one of the other bind_XYZ methods.
  pub fn (s Stmt) bind(typ int, buffer voidptr, buf_len u32)

  // bind_bool binds a single boolean value to the statement `stmt`
  pub fn (s Stmt) bind_bool(b &bool)

  // bind_byte binds a single byte value to the statement `stmt`
  pub fn (s Stmt) bind_byte(b &u8)

  // bind_f32 binds a single f32 value to the statement `stmt`
  pub fn (s Stmt) bind_f32(b &f32)

  // bind_f64 binds a single f64 value to the statement `stmt`
  pub fn (s Stmt) bind_f64(b &f64)

  // bind_i16 binds a single i16 value to the statement `stmt`
  pub fn (s Stmt) bind_i16(b &i16)

  // bind_i64 binds a single i64 value to the statement `stmt`
  pub fn (s Stmt) bind_i64(b &i64)

  // bind_i8 binds a single i8 value to the statement `stmt`
  pub fn (s Stmt) bind_i8(b &i8)

  // bind_int binds a single int value to the statement `stmt`
  pub fn (s Stmt) bind_int(b &int)

  // bind_null binds a single NULL value to the statement `stmt`
  pub fn (s Stmt) bind_null()

  // bind_params binds all the parameters in `stmt`.
  pub fn (s Stmt) bind_params() !

  // bind_res will store one result in the statement `stmt`
  pub fn (s Stmt) bind_res(fields &C.MYSQL_FIELD, dataptr []&u8, lengths []u32, is_null []bool, num_fields int)

  // bind_result_buffer binds one result value, by calling mysql_stmt_bind_result .
  // See https://dev.mysql.com/doc/c-api/8.0/en/mysql-stmt-bind-result.html
  pub fn (s Stmt) bind_result_buffer() !

  // bind_text binds a single string value to the statement `stmt`
  pub fn (s Stmt) bind_text(b string)

  // bind_u16 binds a single u16 value to the statement `stmt`
  pub fn (s Stmt) bind_u16(b &u16)

  // bind_u32 binds a single u32 value to the statement `stmt`
  pub fn (s Stmt) bind_u32(b &u32)

  // bind_u64 binds a single u64 value to the statement `stmt`
  pub fn (s Stmt) bind_u64(b &u64)

  // bind_u8 binds a single u8 value to the statement `stmt`
  pub fn (s Stmt) bind_u8(b &u8)

  // close disposes the prepared `stmt`. The statement becomes invalid, and should not be used anymore after this call.
  // If the current statement has pending or unread results, this method cancels them too.
  // See https://dev.mysql.com/doc/c-api/5.7/en/mysql-stmt-close.html
  pub fn (s Stmt) close() !

  // error returns a proper V error with a human readable description,
  // given the fallback status code returned by the MySQL statement API.
  pub fn (s Stmt) error(fallback_code int) IError

  // execute executes the given `stmt` and waits for the result.
  pub fn (s Stmt) execute() !int

  // fetch_column fetches one column from the current result set row.
  // `bind` provides the buffer where data should be placed.
  // It should be set up the same way as for `mysql_stmt_bind_result()`.
  // `column` indicates which column to fetch. The first column is numbered 0.
  pub fn (s Stmt) fetch_column(bind &C.MYSQL_BIND, column int) !

  // fetch_fields retrieves the fields from the metadata result of the execution of `stmt`.
  // See https://dev.mysql.com/doc/c-api/5.7/en/mysql-fetch-fields.html
  // See also Result.n_fields for the size of the returned C array.
  pub fn (s Stmt) fetch_fields(res &C.MYSQL_RES) &C.MYSQL_FIELD

  // fetch_stmt fetches the next row in the result set. It returns the status of the execution of mysql_stmt_fetch .
  // See https://dev.mysql.com/doc/c-api/5.7/en/mysql-stmt-fetch.html
  pub fn (s Stmt) fetch_stmt() !int

  // gen_metadata executes mysql_stmt_result_metadata over the given `stmt`
  // It requires that the statement has produced a result set, since the metadata will be for that result set.
  // See https://dev.mysql.com/doc/c-api/5.7/en/mysql-stmt-result-metadata.html
  pub fn (s Stmt) gen_metadata() &C.MYSQL_RES

  // next retrieves the next available result from the execution of `stmt`
  pub fn (s Stmt) next() !int

  // prepare a statement for execution.
  pub fn (s Stmt) prepare() !

  // store_result will *buffer the complete result set* from the execution of `stmt` *on the client side*.
  // Note: result sets are produced by calling mysql_stmt_execute() to executed prepared statements for SQL
  // statements such as SELECT, SHOW, DESCRIBE, and EXPLAIN.
  // By default, result sets for successfully executed prepared statements are *not buffered on the client*,
  // and mysql_stmt_fetch() fetches them one at a time from the server.
  // Note 2: call store_result, *after* binding data buffers with bind_result_buffer,
  // and *before* calling fetch_stmt to fetch rows.
  // See https://dev.mysql.com/doc/c-api/8.0/en/mysql-stmt-store-result.html
  pub fn (s Stmt) store_result() !

  // str returns a text representation of the given mysql statement `s`.
  pub fn (s Stmt) str() string

  // close acts on a StmtHandle to close the mysql Stmt
  // meaning it is no longer available for use
  pub fn (s StmtHandle) close()

  // execute takes in an array of params that will be bound to the statement,
  // followed by it's execution
  // Returns an array of Rows, which will be empty if nothing is returned
  // from the query, or possibly an error value
  pub fn (s StmtHandle) execute(params []string) ![]Row

  // execute_result executes the statement and returns rows with column names.
  pub fn (s StmtHandle) execute_result(params []string) !RowSet

  // close frees an unbuffered result, discards any later results from a
  // multi-statement query, and releases its connection lock. It is safe to call
  // close more than once, including through copied handles.
  pub fn (s StreamResult) close()

  // fields returns metadata for the streamed result columns.
  pub fn (s StreamResult) fields() []Field

  // next_batch reads at most `size` rows from the server. An empty batch means
  // that the result is exhausted. Exhausting the result closes it automatically.
  pub fn (s StreamResult) next_batch(size int) ![]NullableRow

  // close frees pending statement results, closes the statement, and releases
  // its connection lock. It is safe to call close more than once.
  pub fn (s StreamStmt) close()

  // execute binds string parameters and starts the unbuffered statement result.
  pub fn (s StreamStmt) execute(params []string) !

  // fields returns metadata for the prepared statement result columns.
  pub fn (s StreamStmt) fields() []Field

  // next_batch reads at most `size` rows from the prepared statement result. An
  // empty batch means that the result is exhausted and has been closed.
  pub fn (s StreamStmt) next_batch(size int) ![]NullableRow

  // connect attempts to establish a connection to a MySQL server.
  pub fn connect(config Config) !DB

  // debug does a `DBUG_PUSH` with the given string.
  // `debug()` uses the Fred Fish debug library.
  // To use this function, you must compile the client library to support debugging.
  // See https://dev.mysql.com/doc/c-api/8.0/en/mysql-debug.html
  pub fn debug(debug string)

  // get_client_info returns client version information as a string.
  pub fn get_client_info() string

  // get_client_version returns the client version information as an integer.
  pub fn get_client_version() u64

  // new_connection_pool creates a new connection pool with the given size and configuration.
  pub fn new_connection_pool(config Config, size int) !ConnectionPool
  // Represents c in `db.mysql`. Refer to the type as `C` in declarations that use this module.
  pub struct C {
  }
  // Represents config in `db.mysql`. Pass to `mysql.connect()` and `mysql.new_connection_pool()`.
  pub struct Config {
  pub:
    // Name of the database to select when opening the connection. Example initializer: `dbname: 'mysql'`. Used by `connect()`.
    dbname string
    // Set flag when constructing `Config`. Example initializer: `flag: mysql.ConnectionFlag.client_multi_statements`. Used by `connect()`.
    flag ConnectionFlag
    // Network host to contact. Supply the port separately when the configuration has a `port` field. Defaults to `'127.0.0.1'`. Used by `connect()`.
    host string

    // local_infile enables `LOAD DATA LOCAL INFILE`, which libmysqlclient 8.x
    // disables by default. It sets `MYSQL_OPT_LOCAL_INFILE` before connecting and
    // adds the `.client_local_files` capability flag, since the statement needs
    // both. The server must also allow it (`local_infile=ON`).
    local_infile bool
    // Credential passed during authentication. Avoid including it in logs or error messages. Used by `connect()`.
    password string

    // Defaults to `3306` when omitted from the `Config` initializer.
    port u32
    // Set SSL ca when constructing `Config`. Used by `connect()`.
    ssl_ca string
    // Set SSL capath when constructing `Config`. Used by `connect()`.
    ssl_capath string
    // Path to the certificate supplied when setting up the TLS connection. Used by `connect()`.
    ssl_cert string
    // Set SSL cipher when constructing `Config`. Used by `connect()`.
    ssl_cipher string

    // SSL params, only valid when set .client_ssl
    ssl_key string

    // ssl_mode controls the SSL/TLS negotiation policy via `MYSQL_OPT_SSL_MODE`.
    // Set it to `.disabled` to connect to servers without TLS support
    // (libmysqlclient 8.x otherwise tries `.preferred`/`.required`, which can
    // fail against servers built without SSL). When left as `.unset`, no
    // `MYSQL_OPT_SSL_MODE` call is made and the libmysqlclient default applies.
    ssl_mode SslMode
    // Set user when constructing `Config`. Used by `connection_user()`.
    user string
    // Account name used during authentication. Keep credentials separate from addresses displayed in diagnostics. Example initializer: `username: 'root'`. Used by `connection_user()`.
    username string
  }
  // Represents connection pool in `db.mysql`. Returned by `mysql.new_connection_pool()`.
  pub struct ConnectionPool {
  }
  // Represents db in `db.mysql`. Pass to `mysql.ConnectionPool.release()`.
  pub struct DB {
  }

  // Field contains metadata for one column in a MySQL result set.
  pub struct Field {
  pub:
    // Catalog of `Field`. Used by `str()`.
    catalog string
    // Catalog length of `Field`. Used by `str()`.
    catalog_length u32
    // Charsetnr of `Field`. Used by `str()`.
    charsetnr u32
    // Db of `Field`. Used by `str()`.
    db string
    // Db length of `Field`. Used by `str()`.
    db_length u32
    // Decimals of `Field`. Used by `str()`.
    decimals u32
    // Def of `Field`. Used by `str()`.
    def string
    // Def length of `Field`. Used by `str()`.
    def_length u32
    // Flags of `Field`. Used by `str()`.
    flags u32
    // Number of units tracked by `Field`. Use this count when iterating over the corresponding data. Used by `str()`.
    length u64
    // Maximum length tracked by `Field`. Used by `str()`.
    max_length u64
    // Name identifying the `Field` entry in `db.mysql`. Used by `str()`.
    name string
    // Name length of `Field`. Used by `str()`.
    name_length u32
    // Org name of `Field`. Used by `str()`.
    org_name string
    // Org name length of `Field`. Used by `str()`.
    org_name_length u32
    // Org table of `Field`. Used by `str()`.
    org_table string
    // Org table length of `Field`. Used by `str()`.
    org_table_length u32
    // Table of `Field`. Used by `str()`.
    table string
    // Table length of `Field`. Used by `str()`.
    table_length u32
    // Type of `Field`. Used by `str()`.
    type FieldType
  }
  // Represents my SQL transaction param in `db.mysql`. Pass to `mysql.DB.begin()`.
  pub struct MySQLTransactionParam {
  }

  // NullableRow contains streamed values while preserving SQL NULL as `none`.
  pub struct NullableRow {
  pub:
    // Vals of `NullableRow`. Used by `val()` and `values()`.
    vals []?string
  }
  // Represents result in `db.mysql`. Returned by `mysql.DB.query()` and `mysql.DB.real_query()`.
  pub struct Result {
  pub:
    // Result referenced by `Result`. Ensure the referenced value remains valid while this field is in use. Defaults to `unsafe { nil }`. Used by `fetch_row()` and `n_rows()`.
    result &C.MYSQL_RES
  }
  // Represents row in `db.mysql`. Returned by `mysql.DB.exec()` and `mysql.DB.exec_multi()`.
  pub struct Row {
  pub:
    // Vals of `Row`. Used by `val()` and `values()`.
    vals []string
  }

  // RowSet contains materialized rows and their column names.
  pub struct RowSet {
  pub:
    // Names of `RowSet`. Iterate over `obj.names` or inspect `obj.names.len` before indexing.
    names []string
    // Rows of `RowSet`. Iterate over `obj.rows` or inspect `obj.rows.len` before indexing.
    rows []Row
  }
  // Represents stmt in `db.mysql`. Returned by `mysql.DB.init_stmt()`.
  pub struct Stmt {
  }

  // A StmtHandle is created through prepare, it will be bound
  // to one DB connection and will become unusable if the connection
  // is closed
  pub struct StmtHandle {
  }

  // StreamResult reads an unbuffered query result in batches. It keeps the
  // connection exclusively locked until the result is exhausted or closed.
  // A StreamResult must be consumed and closed on the thread that created it.
  pub struct StreamResult {
  }

  // StreamStmt is a one-shot prepared statement whose result is fetched in
  // batches. It keeps the connection exclusively locked until exhausted or
  // closed, and must be consumed and closed on the thread that created it.
  pub struct StreamStmt {
  }
