// `db` is a namespace that contains several useful modules for operating with databases (SQLite, MySQL, MSQL, etc.)
module db

  // DriverKind selects the backend used by `open`.
  pub enum DriverKind

  // TransactionCommand identifies a transaction operation for an optional TransactionDriver.
  pub enum TransactionCommand

  // close returns the connection to its pool and invalidates every copy of this handle.
  pub fn (s Conn) close() !

  // exec executes query on this checked-out physical connection.
  pub fn (s Conn) exec(query string) ![]DriverRow

  // exec_one returns one row from this checked-out physical connection.
  pub fn (s Conn) exec_one(query string) !DriverRow

  // exec_param_many executes query with parameters on this connection.
  pub fn (s Conn) exec_param_many(query string, params []string) ![]DriverRow

  // reset invokes the driver's backend-defined reset for this checked-out connection.
  // Finish manual transactions and any required session cleanup before releasing it.
  pub fn (s Conn) reset() !

  // validate checks whether this checked-out connection is usable.
  pub fn (s Conn) validate() !bool

  // acquire pins a connection for multiple statements or backend-specific SQL transactions.
  pub fn (s DB) acquire() !&Conn

  // begin acquires an exclusive connection and starts a transaction using the driver's defaults.
  // A failed start discards the connection because its transaction state may be uncertain.
  pub fn (s DB) begin() !&Tx

  // close stops acquisition and closes idle connections; borrowed connections close on release.
  pub fn (s DB) close() !

  // exec executes query on an acquired connection and returns it to the pool.
  pub fn (s DB) exec(query string) ![]DriverRow

  // exec_one returns one row and returns the acquired connection to the pool.
  pub fn (s DB) exec_one(query string) !DriverRow

  // exec_param_many executes a parameterized query and releases the acquired connection.
  pub fn (s DB) exec_param_many(query string, params []string) ![]DriverRow

  // ping verifies that a connection can be acquired and validated.
  pub fn (s DB) ping() !

  // set_conn_max_lifetime changes physical connection lifetime; zero disables expiration.
  pub fn (s DB) set_conn_max_lifetime(d time.Duration)

  // set_max_idle_conns changes the retained idle connection limit.
  pub fn (s DB) set_max_idle_conns(n int)

  // set_max_open_conns changes the physical connection limit; zero means unlimited.
  pub fn (s DB) set_max_open_conns(n int)

  // stats returns a consistent snapshot of pool counters.
  pub fn (s DB) stats() PoolStats

  // get_string returns the value for the given column name, or '' if it is missing.
  pub fn (s DriverRow) get_string(col_name string) string

  // val returns the value at `index`.
  pub fn (s DriverRow) val(index int) string

  // values returns all row values.
  pub fn (s DriverRow) values() []string

  // acquire returns a fresh handle, waiting when the physical connection limit is reached.
  // Reused connections are validated before they are handed to the caller.
  pub fn (s Pool) acquire() !&Conn

  // close stops acquisition, wakes waiting callers, and closes idle connections.
  // Checked-out connections close when released; close is idempotent.
  pub fn (s Pool) close()

  // release detaches the handle, resets its session, and returns or closes the connection.
  // Releasing a handle again is harmless; handles belonging to another pool are ignored.
  pub fn (s Pool) release(conn &Conn)

  // set_max_idle changes the idle connection limit; zero retains no idle connections.
  pub fn (s Pool) set_max_idle(n int)

  // set_max_lifetime changes connection lifetime; nonpositive values disable expiration.
  pub fn (s Pool) set_max_lifetime(d time.Duration)

  // set_max_open changes capacity; negative values mean unlimited.
  pub fn (s Pool) set_max_open(n int)

  // stats returns a consistent snapshot of the pool's counters.
  pub fn (s Pool) stats() PoolStats

  // commit commits and releases the pinned connection. A failure discards the connection.
  // The transaction is finished even when the driver reports an error.
  pub fn (s Tx) commit() !

  // exec executes query on the transaction's pinned connection.
  pub fn (s Tx) exec(query string) ![]DriverRow

  // exec_one returns one row from the transaction's pinned connection.
  pub fn (s Tx) exec_one(query string) !DriverRow

  // exec_param_many executes a parameterized query on the transaction's pinned connection.
  pub fn (s Tx) exec_param_many(query string, params []string) ![]DriverRow

  // release_savepoint removes a savepoint if supported by the driver's SQL dialect.
  pub fn (s Tx) release_savepoint(name string) !

  // rollback rolls back and releases the pinned connection. A failure discards the connection.
  // The transaction is finished even when the driver reports an error.
  pub fn (s Tx) rollback() !

  // rollback_to rolls back to the named savepoint without finishing the transaction.
  pub fn (s Tx) rollback_to(name string) !

  // savepoint creates a savepoint named name, which must contain only identifier characters.
  pub fn (s Tx) savepoint(name string) !

  // new_db constructs a lazily connected SQL handle using a third-party driver factory.
  pub fn new_db(factory DriverFactory, cfg PoolConfig) &DB

  // new_pool creates a pool without opening a physical connection.
  pub fn new_pool(factory DriverFactory, cfg PoolConfig) &Pool

  // open creates a normalized database driver for the selected backend.
  //
  // SQLite support is available by default. PostgreSQL, MySQL, and MSSQL are
  // compiled in only when `-d db_pg`, `-d db_mysql`, or `-d db_mssql` is used,
  // avoiding unconditional dependencies on their C client libraries.
  pub fn open(config DriverConfig) !&Driver

  // open_pooled constructs a lazily connected pool for a built-in database driver.
  // Connection errors are reported when a connection is first acquired.
  pub fn open_pooled(config DriverConfig, cfg PoolConfig) &DB

  // Driver is the minimal common database connection interface exposed by the
  // top-level `db` module. Backend-specific APIs remain available in their
  // existing modules.
  pub interface Driver

  // DriverFactory opens independent physical connections for a Pool.
  pub interface DriverFactory

  // TransactionDriver optionally overrides transaction commands for a Driver's SQL dialect.
  // Drivers without this interface use BEGIN, COMMIT, ROLLBACK, and SQL savepoint statements.
  // name is a validated identifier for savepoint commands and empty for other commands.
  pub interface TransactionDriver

  // Conn is a checked-out pool handle. Closing any copy invalidates all copies of the handle.
  // Released handles cannot reach a reused driver.
  pub struct Conn {
  }

  // DB is a pool-backed SQL handle. Each operation borrows and releases one connection.
  pub struct DB {
  }

  // DriverConfig contains the common connection fields used by `open`.
  //
  // SQLite uses `path` or, when empty, `dbname`.
  // PostgreSQL/MySQL use the network/user fields. MSSQL also accepts ODBC
  // fields such as `conn_str`, `dsn`, `driver`, `server`, `uid`, `pwd`, and
  // `options`.
  pub struct DriverConfig {
  pub:
    // Set conn string when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    conn_str string
    // Name of the database to select when opening the connection. Pass to `db.open()` and `db.open_pooled()`.
    dbname string
    // Set driver when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    driver string
    // Set dsn when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    dsn string
    // Network host to contact. Supply the port separately when the configuration has a `port` field. Pass to `db.open()` and `db.open_pooled()`.
    host string
    // Set kind when constructing `DriverConfig`. Example initializer: `kind: .sqlite`. Used by `open()`.
    kind DriverKind
    // Set options when constructing `DriverConfig`. Look up individual entries by key or iterate over key-value pairs.
    options map[string]string
    // Credential passed during authentication. Avoid including it in logs or error messages. Pass to `db.open()` and `db.open_pooled()`.
    password string
    // Set path when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    path string
    // TCP or UDP endpoint number. Use the port configured on the peer rather than assuming the protocol default. Pass to `db.open()` and `db.open_pooled()`.
    port int
    // Set pwd when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    pwd string
    // Set server when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    server string
    // Set SSL ca when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    ssl_ca string
    // Set SSL capath when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    ssl_capath string
    // Path to the certificate supplied when setting up the TLS connection. Pass to `db.open()` and `db.open_pooled()`.
    ssl_cert string
    // Set SSL cipher when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    ssl_cipher string
    // Set SSL crl when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    ssl_crl string
    // Select the private key corresponding to the configured client certificate. Pass to `db.open()` and `db.open_pooled()`.
    ssl_key string
    // Set SSL mode when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    ssl_mode string
    // Set uid when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    uid string
    // Set user when constructing `DriverConfig`. Pass to `db.open()` and `db.open_pooled()`.
    user string
    // Account name used during authentication. Keep credentials separate from addresses displayed in diagnostics. Pass to `db.open()` and `db.open_pooled()`.
    username string
  }

  // DriverRow is the normalized row type returned by `Driver` implementations.
  pub struct DriverRow {
  pub:
    // Names of `DriverRow`. Used by `get_string()`.
    names []string
    // Vals of `DriverRow`. Used by `val()` and `values()`.
    vals []string
  }

  // Pool manages independent Driver connections supplied by a DriverFactory.
  pub struct Pool {
  }

  // PoolConfig sets connection limits. Zero max_open_conns means unlimited.
  pub struct PoolConfig {
  pub:
    // Set conn maximum lifetime when constructing `PoolConfig`. Used by `new_pool()`.
    conn_max_lifetime time.Duration

    // Defaults to `2` when omitted from the `PoolConfig` initializer.
    max_idle_conns int
    // Set maximum open conns when constructing `PoolConfig`. Used by `new_pool()`.
    max_open_conns int
  }

  // PoolStats describes physical connections and callers waiting for capacity.
  pub struct PoolStats {
  pub:
    // Idle of `PoolStats`. Example initializer: `idle: p.idle.len`.
    idle int
    // In use of `PoolStats`. Returned by `db.DB.stats()` and `db.Pool.stats()`.
    in_use int
    // Maximum open connections tracked by `PoolStats`. Returned by `db.DB.stats()` and `db.Pool.stats()`.
    max_open_connections int
    // Open connections of `PoolStats`. Returned by `db.DB.stats()` and `db.Pool.stats()`.
    open_connections int
    // Wait count of `PoolStats`. Example initializer: `wait_count: p.waiters.len`.
    wait_count int
  }

  // Tx owns one pooled connection until commit or rollback, including when either fails.
  // Its operations are serialized; using a finished transaction returns an error.
  // Call rollback in a defer to ensure abandoned transactions release their connection.
  pub struct Tx {
  }
