// `pg` is a wrapper for the PostgreSQL client library. It provides access to a PostgreSQL database server.
module pg
  // Select one of the conn status type alternatives in `db.pg`. Use the named variants when matching a value.
  pub enum ConnStatusType
  // Select one of the exec status type alternatives in `db.pg`. Use the named variants when matching a value.
  pub enum ExecStatusType
  // Select one of the oid alternatives in `db.pg`. Use the named variants when matching a value.
  pub enum Oid
  // Select one of the pq transaction level alternatives in `db.pg`. Use the named variants when matching a value.
  pub enum PQTransactionLevel

  // SslMode controls PostgreSQL SSL/TLS negotiation through libpq's `sslmode`
  // connection keyword.
  pub enum SslMode

  // connection_user returns the configured username, accepting both `user` and `username`.
  pub fn (s Config) connection_user() !string

  // begin_on_conn begins a transaction on this single connection. Most callers
  // should use `DB.begin()` instead, which returns a `Tx` that owns the
  // underlying conn for the lifetime of the transaction.
  pub fn (s Conn) begin_on_conn(param PQTransactionParam) !

  // close releases this conn back to its pool. Safe to call more than once:
  // `release` detaches the wrapper from the underlying handle on the first
  // call (nils `c.conn`), so any subsequent close or method invocation on the
  // same `&Conn` is a no-op or a benign error rather than a use-after-free.
  pub fn (s Conn) close() !

  // commit commits the current transaction on this connection.
  pub fn (s Conn) commit() !

  // consume_input reads any available input from the server.
  // This must be called before get_notification() to ensure pending notifications are processed.
  // Returns true on success, false if there was an error reading from the connection.
  pub fn (s Conn) consume_input() !bool

  // copy_expert executes COPY command
  // https://www.postgresql.org/docs/9.5/libpq-copy.html
  pub fn (s Conn) copy_expert(query string, mut file io.ReaderWriter) !int

  // create is used internally by V's ORM for processing table creation queries (DDL).
  pub fn (s Conn) create(table orm.Table, fields []orm.TableField) !

  // delete is used internally by V's ORM for processing `DELETE ` queries.
  pub fn (s Conn) delete(table orm.Table, where orm.QueryData) !

  // drop is used internally by V's ORM for processing table destroying queries (DDL).
  pub fn (s Conn) drop(table orm.Table) !

  // escape_literal returns `value` as a quoted PostgreSQL literal that is safe to interpolate into
  // a query. Prefer parameterized queries when they can express the operation.
  pub fn (s Conn) escape_literal(value string) !string

  // exec submits a command to the database server and wait for the result, returning an error on failure and a row set on success
  pub fn (s Conn) exec(query string) ![]Row

  // exec_no_null works like exec, but the fields can't be NULL, no optionals
  pub fn (s Conn) exec_no_null(query string) ![]RowNoNull

  // exec_one executes a query and returns its first row as a result, or an error on failure
  pub fn (s Conn) exec_one(query string) !Row

  // exec_param executes a query with 1 parameter ($1), and returns either an error on failure, or the full result set on success
  pub fn (s Conn) exec_param(query string, param string) ![]Row

  // exec_param2 executes a query with 2 parameters ($1) and ($2), and returns either an error on failure, or the full result set on success
  pub fn (s Conn) exec_param2(query string, param string, param2 string) ![]Row

  // exec_param_many executes a query with the parameters provided as ($1), ($2), ($n)
  pub fn (s Conn) exec_param_many(query string, params []string) ![]Row

  // exec_param_many executes a query with the parameters provided as ($1), ($2), ($n) and returns a `Result`
  pub fn (s Conn) exec_param_many_result(query string, params []string) !Result

  // exec_prepared sends a request to execute a prepared statement with given parameters, and waits for the result. The number of parameters must match with the parameters declared in the prepared statement.
  pub fn (s Conn) exec_prepared(name string, params []string) ![]Row

  // exec_prepared sends a request to execute a prepared statement with given parameters, and waits for the result. The number of parameters must match with the parameters declared in the prepared statement.
  // returns `Result`
  pub fn (s Conn) exec_prepared_result(name string, params []string) !Result

  // exec_result submits a command to the database server and wait for the result, returning an error on failure and a `Result` set on success
  pub fn (s Conn) exec_result(query string) !Result

  // execute runs a raw SQL query and returns result rows as driver-agnostic orm.Row values,
  // with column names populated from the result metadata.
  pub fn (s Conn) execute(query string) ![]orm.Row

  // get_notification returns the next pending notification from the server, if any.
  // Returns none if there are no pending notifications.
  // You should call consume_input() before this to ensure all pending notifications are available.
  pub fn (s Conn) get_notification() ?Notification

  // insert is used internally by V's ORM for processing `INSERT ` queries.
  pub fn (s Conn) insert(table orm.Table, data orm.QueryData) !

  // is_bad reports whether the underlying libpq connection has gone bad
  // (e.g. dropped TCP, server idle-timeout).
  pub fn (s Conn) is_bad() bool

  // is_expired reports whether the conn has lived longer than `max_lifetime`.
  // A `max_lifetime` of zero means "no limit".
  pub fn (s Conn) is_expired(max_lifetime time.Duration) bool

  // last_id is used internally by V's ORM for post-processing `INSERT ` queries.
  pub fn (s Conn) last_id() int

  // listen registers the connection to receive notifications on the specified channel.
  // After calling this, use consume_input() and get_notification() to receive notifications.
  pub fn (s Conn) listen(channel string) !

  // notify sends a notification on the specified channel with an optional payload.
  // All connections currently listening on that channel will receive the notification.
  pub fn (s Conn) notify(channel string, payload string) !

  // orm_begin starts a transaction on this conn.
  pub fn (s Conn) orm_begin() !

  // orm_commit commits the transaction on this conn.
  pub fn (s Conn) orm_commit() !

  // orm_release_savepoint releases a savepoint on this conn.
  pub fn (s Conn) orm_release_savepoint(name string) !

  // orm_rollback rolls back the transaction on this conn.
  pub fn (s Conn) orm_rollback() !

  // orm_rollback_to rolls back to a savepoint on this conn.
  pub fn (s Conn) orm_rollback_to(name string) !

  // orm_savepoint creates a savepoint on this conn.
  pub fn (s Conn) orm_savepoint(name string) !

  // prepare submits a request to create a prepared statement with the given parameters, and waits for completion. You must provide the number of parameters (`$1, $2, $3 ...`) used in the statement
  pub fn (s Conn) prepare(name string, query string, num_params int) !

  // q_int submit a command to the database server and
  // returns an the first field in the first tuple
  // converted to an int. If no row is found or on
  // command failure, an error is returned
  pub fn (s Conn) q_int(query string) !int

  // q_string submit a command to the database server and
  // returns an the first field in the first tuple
  // as a string. If no row is found or on
  // command failure, an error is returned
  pub fn (s Conn) q_string(query string) !string

  // q_strings submit a command to the database server and
  // returns the resulting row set. Alias of `exec`
  pub fn (s Conn) q_strings(query string) ![]Row

  // release_savepoint releases a specified savepoint on this connection.
  pub fn (s Conn) release_savepoint(savepoint string) !

  // reset returns the connection to initial state for reuse
  pub fn (s Conn) reset() !

  // rollback rolls back the current transaction on this connection.
  pub fn (s Conn) rollback() !

  // rollback_to rolls back to a specified savepoint on this connection.
  pub fn (s Conn) rollback_to(savepoint string) !

  // savepoint creates a new savepoint on this connection.
  pub fn (s Conn) savepoint(savepoint string) !

  // select is used internally by V's ORM for processing `SELECT ` queries.
  pub fn (s Conn) select(config orm.SelectConfig, data orm.QueryData, where orm.QueryData) ![][]orm.Primitive

  // socket returns the file descriptor of the connection socket to the server.
  // This is useful for applications that want to use select() or poll() to wait
  // for notifications without blocking. Returns -1 if no valid socket.
  pub fn (s Conn) socket() int

  // unlisten unregisters the connection from receiving notifications on the specified channel.
  // Use unlisten_all() to unregister from all channels.
  pub fn (s Conn) unlisten(channel string) !

  // unlisten_all unregisters the connection from all notification channels.
  pub fn (s Conn) unlisten_all() !

  // update is used internally by V's ORM for processing `UPDATE ` queries.
  pub fn (s Conn) update(table orm.Table, data orm.QueryData, where orm.QueryData) !

  // validate checks if the connection is still usable
  pub fn (s Conn) validate() !bool

  // begin starts a new transaction and returns a `Tx` that pins a conn from
  // the pool. The conn is released when `Tx.commit()` or `Tx.rollback()` is
  // called. The default isolation level is REPEATABLE READ (matching the old
  // single-conn API); pass `PQTransactionParam{ transaction_level: ... }` to
  // override.
  pub fn (s DB) begin(param PQTransactionParam) !&Tx

  // close shuts down the pool and tears down all idle connections.
  // In-flight conns will be closed when released.
  pub fn (s DB) close() !

  // conn checks a conn out of the pool. The caller is responsible for calling
  // `conn.close()` when done; failing to do so leaks the conn. Use this when
  // you need session-bound operations like LISTEN/NOTIFY.
  pub fn (s DB) conn() !&Conn

  // copy_expert runs a COPY command on a pooled conn.
  pub fn (s DB) copy_expert(query string, mut file io.ReaderWriter) !int

  // create acquires a conn from the pool and runs CREATE TABLE on it.
  pub fn (s DB) create(table orm.Table, fields []orm.TableField) !

  // delete acquires a conn from the pool and runs the ORM DELETE on it.
  pub fn (s DB) delete(table orm.Table, where orm.QueryData) !

  // drop acquires a conn from the pool and runs DROP TABLE on it.
  pub fn (s DB) drop(table orm.Table) !

  // exec runs `query` on a pooled conn and returns the rows.
  pub fn (s DB) exec(query string) ![]Row

  // exec_no_null runs `query` and returns rows with no nullable fields.
  pub fn (s DB) exec_no_null(query string) ![]RowNoNull

  // exec_one runs `query` and returns its first row.
  pub fn (s DB) exec_one(query string) !Row

  // exec_param runs `query` with a single `$1` parameter.
  pub fn (s DB) exec_param(query string, param string) ![]Row

  // exec_param2 runs `query` with two parameters (`$1`, `$2`).
  pub fn (s DB) exec_param2(query string, param string, param2 string) ![]Row

  // exec_param_many runs `query` with the given parameters.
  pub fn (s DB) exec_param_many(query string, params []string) ![]Row

  // exec_param_many_result runs `query` with parameters and returns a `Result`.
  pub fn (s DB) exec_param_many_result(query string, params []string) !Result

  // exec_prepared runs a previously-prepared statement.
  pub fn (s DB) exec_prepared(name string, params []string) ![]Row

  // exec_prepared_result runs a previously-prepared statement and returns a `Result`.
  pub fn (s DB) exec_prepared_result(name string, params []string) !Result

  // exec_result runs `query` and returns a `Result` (rows + column index).
  pub fn (s DB) exec_result(query string) !Result

  // execute runs a raw SQL query on a pooled conn and returns result rows.
  pub fn (s DB) execute(query string) ![]orm.Row

  // insert acquires a conn from the pool, runs the ORM INSERT on it, and
  // stashes LASTVAL() captured on the same session for the calling thread.
  // V's `sql db { insert ... }` macro emits a follow-up `db.last_id()` call;
  // stashing here lets that read return the correct id even though the pool
  // may hand out a different conn for the second call.
  pub fn (s DB) insert(table orm.Table, data orm.QueryData) !

  // last_id returns the id stashed by this thread's most recent `DB.insert`
  // (or 0 if there is none). LASTVAL() itself is session-scoped, so calling
  // it on a freshly-checked-out pool conn would return the wrong value or 0;
  // `DB.insert` captures it on the same conn that ran the INSERT and stashes
  // it per-thread, which is what V's ORM macro expects.
  pub fn (s DB) last_id() int

  // prepare registers a prepared statement on a transient conn.
  // For repeated use, pin a conn via `db.conn()`.
  pub fn (s DB) prepare(name string, query string, num_params int) !

  // q_int runs `query` and returns the first column of the first row as int.
  pub fn (s DB) q_int(query string) !int

  // q_string runs `query` and returns the first column of the first row as string.
  pub fn (s DB) q_string(query string) !string

  // q_strings runs `query` and returns the full row set (alias of `exec`).
  pub fn (s DB) q_strings(query string) ![]Row

  // reset is a no-op kept for ORM compatibility.
  pub fn (s DB) reset() !

  // select acquires a conn from the pool and runs the ORM SELECT on it.
  pub fn (s DB) select(config orm.SelectConfig, data orm.QueryData, where orm.QueryData) ![][]orm.Primitive

  // set_conn_max_lifetime sets the maximum amount of time a conn may be reused.
  // A value of zero means conns are reused indefinitely.
  pub fn (s DB) set_conn_max_lifetime(d time.Duration)

  // set_max_idle_conns caps the number of idle connections kept warm.
  pub fn (s DB) set_max_idle_conns(n int)

  // set_max_open_conns caps the total number of open connections.
  // A value of 0 means unlimited (the default, like Go).
  pub fn (s DB) set_max_open_conns(n int)

  // stats returns a snapshot of the pool state.
  pub fn (s DB) stats() PoolStats

  // update acquires a conn from the pool and runs the ORM UPDATE on it.
  pub fn (s DB) update(table orm.Table, data orm.QueryData, where orm.QueryData) !

  // validate borrows a conn from the pool and checks it is alive.
  pub fn (s DB) validate() !bool

  // as_structs is a `Result` method that maps the results' rows based on the provided mapping function
  pub fn (s Result) as_structs(mapper fn (Result, Row) !T) ![]T

  // val returns the value at `index`, flattening SQL NULL to an empty string.
  pub fn (s Row) val(index int) string

  // val_opt returns the raw optional value at `index`.
  pub fn (s Row) val_opt(index int) ?string

  // values returns all row values, flattening SQL NULL to empty strings.
  pub fn (s Row) values() []string

  // commit commits the transaction and returns the pinned conn to the pool.
  pub fn (s Tx) commit() !

  // copy_expert runs a COPY command on the pinned conn.
  pub fn (s Tx) copy_expert(query string, mut file io.ReaderWriter) !int

  // create runs CREATE TABLE on the pinned transaction conn.
  pub fn (s Tx) create(table orm.Table, fields []orm.TableField) !

  // delete runs the ORM DELETE on the pinned transaction conn.
  pub fn (s Tx) delete(table orm.Table, where orm.QueryData) !

  // drop runs DROP TABLE on the pinned transaction conn.
  pub fn (s Tx) drop(table orm.Table) !

  // exec runs `query` on the pinned conn.
  pub fn (s Tx) exec(query string) ![]Row

  // exec_no_null runs `query` and returns rows with no nullable fields.
  pub fn (s Tx) exec_no_null(query string) ![]RowNoNull

  // exec_one runs `query` and returns its first row.
  pub fn (s Tx) exec_one(query string) !Row

  // exec_param runs `query` with one `$1` parameter.
  pub fn (s Tx) exec_param(query string, param string) ![]Row

  // exec_param2 runs `query` with two parameters.
  pub fn (s Tx) exec_param2(query string, param string, param2 string) ![]Row

  // exec_param_many runs `query` with the given parameters.
  pub fn (s Tx) exec_param_many(query string, params []string) ![]Row

  // exec_param_many_result runs `query` with parameters and returns a `Result`.
  pub fn (s Tx) exec_param_many_result(query string, params []string) !Result

  // exec_prepared runs a previously-prepared statement on the pinned conn.
  pub fn (s Tx) exec_prepared(name string, params []string) ![]Row

  // exec_prepared_result runs a previously-prepared statement on the pinned conn.
  pub fn (s Tx) exec_prepared_result(name string, params []string) !Result

  // exec_result runs `query` and returns a `Result`.
  pub fn (s Tx) exec_result(query string) !Result

  // execute runs a raw SQL query on the pinned transaction conn and returns result rows.
  pub fn (s Tx) execute(query string) ![]orm.Row

  // insert runs the ORM INSERT on the pinned transaction conn.
  pub fn (s Tx) insert(table orm.Table, data orm.QueryData) !

  // last_id returns the last inserted id on the pinned conn.
  pub fn (s Tx) last_id() int

  // orm_begin is a no-op on Tx (begin already ran when the Tx was created).
  // It exists so Tx satisfies `orm.TransactionalConnection` for nested savepoints.
  pub fn (s Tx) orm_begin() !

  // orm_commit commits the Tx.
  pub fn (s Tx) orm_commit() !

  // orm_release_savepoint releases a savepoint inside the Tx.
  pub fn (s Tx) orm_release_savepoint(name string) !

  // orm_rollback rolls back the Tx.
  // It does nothing when the Tx already finished, e.g. after a failed `orm_commit`, which ends the
  // transaction on the server and releases the Tx, so `orm.transaction` reports only the commit error.
  pub fn (s Tx) orm_rollback() !

  // orm_rollback_to rolls back to a savepoint inside the Tx.
  pub fn (s Tx) orm_rollback_to(name string) !

  // orm_savepoint creates a savepoint inside the Tx.
  pub fn (s Tx) orm_savepoint(name string) !

  // prepare registers a prepared statement on the pinned conn.
  pub fn (s Tx) prepare(name string, query string, num_params int) !

  // q_int runs `query` and returns the first column of the first row as int.
  pub fn (s Tx) q_int(query string) !int

  // q_string runs `query` and returns the first column of the first row as string.
  pub fn (s Tx) q_string(query string) !string

  // q_strings runs `query` and returns the full row set (alias of `exec`).
  pub fn (s Tx) q_strings(query string) ![]Row

  // raw returns the pinned conn for advanced use cases. The caller MUST NOT
  // call `close()` on it; the conn is owned by the transaction.
  pub fn (s Tx) raw() !&Conn

  // release_savepoint releases the savepoint named `name`.
  pub fn (s Tx) release_savepoint(name string) !

  // rollback rolls back the transaction and returns the pinned conn to the pool.
  pub fn (s Tx) rollback() !

  // rollback_to rolls the transaction back to the savepoint named `name`.
  pub fn (s Tx) rollback_to(name string) !

  // savepoint creates a savepoint named `name`.
  pub fn (s Tx) savepoint(name string) !

  // select runs the ORM SELECT on the pinned transaction conn.
  pub fn (s Tx) select(config orm.SelectConfig, data orm.QueryData, where orm.QueryData) ![][]orm.Primitive

  // update runs the ORM UPDATE on the pinned transaction conn.
  pub fn (s Tx) update(table orm.Table, data orm.QueryData, where orm.QueryData) !

  // connect creates a new pool and opens an initial connection to verify the
  // config works. The returned `&DB` is safe to share between threads.
  pub fn connect(config Config, pcfg PoolConfig) !&DB

  // connect_direct opens a single physical PostgreSQL connection without
  // creating an internal connection pool. The returned `&Conn` is not safe for
  // concurrent use by multiple V threads; callers are responsible for calling
  // `conn.close()` when done.
  pub fn connect_direct(config Config) !&Conn

  // connect_direct_with_conninfo is the conninfo-string variant of `connect_direct`.
  pub fn connect_direct_with_conninfo(conninfo string) !&Conn

  // connect_with_conninfo is the conninfo-string variant of `connect`.
  pub fn connect_with_conninfo(conninfo string, pcfg PoolConfig) !&DB

  // PGnotify represents a notification received from the server via LISTEN/NOTIFY
  pub struct C {
  }
  // Represents config in `db.pg`. Pass to `pg.connect()` and `pg.connect_direct()`.
  pub struct Config {
  pub:
    // Name of the database to select when opening the connection. Example initializer: `dbname: 'postgres'`.
    dbname string
    // Network host to contact. Supply the port separately when the configuration has a `port` field. Defaults to `'localhost'`.
    host string
    // Credential passed during authentication. Avoid including it in logs or error messages. Example initializer: `password: 'secret'`.
    password string

    // Defaults to `5432` when omitted from the `Config` initializer.
    port int

    // CA certificate file path, maps to sslrootcert
    ssl_ca string

    // client certificate file path, maps to sslcert
    ssl_cert string

    // certificate revocation list file path, maps to sslcrl
    ssl_crl string

    // client key file path, maps to sslkey
    ssl_key string

    // SSL/TLS configuration, passed through to libpq connection keywords.
    ssl_mode SslMode
    // Set user when constructing `Config`. Example initializer: `user: 'postgres'`. Used by `connection_user()`.
    user string
    // Account name used during authentication. Keep credentials separate from addresses displayed in diagnostics. Used by `connection_user()`.
    username string
  }

  // Conn is a single libpq connection. It is NOT safe for concurrent use by
  // multiple V threads (libpq enforces serial use of `PGconn*`). Use it pinned
  // for operations that require a specific connection (LISTEN/NOTIFY, prepared
  // statements scoped to the session, manual transactions). For pooled,
  // thread-safe access prefer `DB`, which checks out a Conn per call.
  pub struct Conn {
  }

  // DB is a thread-safe handle to a PostgreSQL database, backed by a pool of
  // `Conn` objects. It mirrors Go's `database/sql.DB` design: methods on `DB`
  // transparently acquire a conn for the call, then release it back to the
  // pool. For operations that must run on the same physical connection
  // (LISTEN/NOTIFY, session-scoped prepared statements, manual transactions),
  // use `db.conn()` to pin a conn or `db.begin()` to start a transaction.
  pub struct DB {
  }

  // Field contains the metadata that libpq reports for a result column.
  pub struct Field {
  pub:
    // Format of `Field`. Example initializer: `format: 0`.
    format int
    // Name identifying the `Field` entry in `db.pg`. Example initializer: `name: 'id'`.
    name string
    // Size of `Field`. Example initializer: `size: 4`.
    size int
    // Table column of `Field`. Example initializer: `table_column: 0`.
    table_column int
    // Table oid of `Field`. Example initializer: `table_oid: 0`.
    table_oid u32
    // Type modifier of `Field`. Field contains the metadata that libpq reports for a result column.
    type_modifier int
    // Type oid of `Field`. Example initializer: `type_oid: 23`.
    type_oid u32
  }

  // Notification represents a notification received from the server via LISTEN/NOTIFY
  pub struct Notification {
  pub:

    // notification channel name
    channel string

    // notification payload string (may be empty)
    payload string

    // process ID of notifying server process
    pid int
  }
  // Represents pq transaction param in `db.pg`. Pass to `pg.Conn.begin_on_conn()` and `pg.DB.begin()`.
  pub struct PQTransactionParam {
  pub:
    // Transaction level of `PQTransactionParam`. Defaults to `.repeatable_read`. Used by `begin_on_conn()`.
    transaction_level PQTransactionLevel
  }

  // PoolConfig configures pool behavior at construction time.
  pub struct PoolConfig {
  pub:

    // 0 = unlimited
    conn_max_lifetime time.Duration

    // 0 = keep no idle conns
    max_idle_conns int

    // 0 = unlimited
    max_open_conns int
  }

  // PoolStats reports the current state of a `DB`'s connection pool.
  pub struct PoolStats {
  pub:

    // conns parked as idle
    idle int

    // conns currently checked out
    in_use int

    // configured limit (0 = unlimited)
    max_open_connections int

    // total in-use + idle conns
    open_connections int

    // number of callers currently blocked on acquire
    wait_count int
  }
  // Represents result in `db.pg`. Returned by `pg.Conn.exec_param_many_result()` and `pg.Conn.exec_prepared_result()`.
  pub struct Result {
  pub:
    // Cols of `Result`. Look up individual entries by key or iterate over key-value pairs.
    cols map[string]int
    // Column or field metadata for this result. Use the declared order to associate positions with names. Iterate over `obj.fields` or inspect `obj.fields.len` before indexing.
    fields []Field
    // Names of `Result`. Iterate over `obj.names` or inspect `obj.names.len` before indexing.
    names []string
    // Rows of `Result`. Used by `as_structs()`.
    rows []Row
  }
  // Represents row in `db.pg`. Pass to `pg.Result.as_structs()`.
  pub struct Row {
  pub:
    // Vals of `Row`. Used by `val()` and `values()`.
    vals []?string
  }
  // Represents row no null in `db.pg`. Returned by `pg.Conn.exec_no_null()` and `pg.DB.exec_no_null()`.
  pub struct RowNoNull {
  pub:
    // Vals of `RowNoNull`. Iterate over `obj.vals` or inspect `obj.vals.len` before indexing.
    vals []string
  }

  // Tx is a database transaction. It pins a single `Conn` from the pool for
  // the lifetime of the transaction, so all queries run on the same physical
  // connection. The pinned conn is returned to the pool when `commit()` or
  // `rollback()` is called; failing to call either leaks the conn.
  pub struct Tx {
  }
