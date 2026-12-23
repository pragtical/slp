// `sqlite` is a thin wrapper for the SQLite library, which in turn is "a C-language library that implements a small, fast, self-contained, high-reliability, full-featured, SQL database engine."
module sqlite

  // Use `sqlite.sqlite_cantopen` for the declared value `14`.
  pub const sqlite_cantopen

  // Use `sqlite.sqlite_done` for the declared value `101`.
  pub const sqlite_done

  // Use `sqlite.sqlite_error` for the declared value `1`.
  pub const sqlite_error

  // Use `sqlite.sqlite_ioerr_delete` for the declared value `2570`.
  pub const sqlite_ioerr_delete

  // Use `sqlite.sqlite_ioerr_fstat` for the declared value `1802`.
  pub const sqlite_ioerr_fstat

  // Use `sqlite.sqlite_ioerr_fsync` for the declared value `1034`.
  pub const sqlite_ioerr_fsync

  // Use `sqlite.sqlite_ioerr_read` for the declared value `266`.
  pub const sqlite_ioerr_read

  // Use `sqlite.sqlite_ioerr_short_read` for the declared value `522`.
  pub const sqlite_ioerr_short_read

  // Use `sqlite.sqlite_ioerr_write` for the declared value `778`.
  pub const sqlite_ioerr_write

  // https://www.sqlite.org/rescode.html
  pub const sqlite_ok

  // Use `sqlite.sqlite_open_main_db` for the declared value `0x00000100`.
  pub const sqlite_open_main_db

  // Use `sqlite.sqlite_open_main_journal` for the declared value `0x00000800`.
  pub const sqlite_open_main_journal

  // Use `sqlite.sqlite_open_subjournal` for the declared value `0x00002000`.
  pub const sqlite_open_subjournal

  // Use `sqlite.sqlite_open_super_journal` for the declared value `0x00004000`.
  pub const sqlite_open_super_journal

  // Use `sqlite.sqlite_open_temp_db` for the declared value `0x00000200`.
  pub const sqlite_open_temp_db

  // Use `sqlite.sqlite_open_temp_journal` for the declared value `0x00001000`.
  pub const sqlite_open_temp_journal

  // Use `sqlite.sqlite_open_transient_db` for the declared value `0x00000400`.
  pub const sqlite_open_transient_db

  // Use `sqlite.sqlite_open_wal` for the declared value `0x00080000`.
  pub const sqlite_open_wal

  // Use `sqlite.sqlite_row` for the declared value `100`.
  pub const sqlite_row
  // Select one of the journal mode alternatives in `db.sqlite`. Pass to `sqlite.DB.journal_mode()`.
  pub enum JournalMode

  // https://www.sqlite.org/c3ref/c_open_autoproxy.html
  pub enum OpenModeFlag

  // Result represents Sqlite Result and Error Codes
  // see https://www.sqlite.org/rescode.html
  pub enum Result
  // Select one of the sqlite3 transaction level alternatives in `db.sqlite`. Use the named variants when matching a value.
  pub enum Sqlite3TransactionLevel
  // Select one of the sync mode alternatives in `db.sqlite`. Pass to `sqlite.DB.synchronization_mode()`.
  pub enum SyncMode

  // acquire gets a connection from the pool
  pub fn (s ConnectionPool) acquire() !DB

  // close closes all connections in the pool.
  pub fn (s ConnectionPool) close()

  // release returns a connection back to the pool.
  pub fn (s ConnectionPool) release(conn DB)

  // begin begins a new transaction.
  pub fn (s DB) begin(param Sqlite3TransactionParam) !

  // busy_timeout sets a busy timeout in milliseconds.
  // Sleeps for a specified amount of time when a table is locked. The handler
  // will sleep multiple times until at least "ms" milliseconds of sleeping have accumulated.
  // (see https://www.sqlite.org/c3ref/busy_timeout.html)
  pub fn (s DB) busy_timeout(ms int) int

  // close Closes the DB.
  // TODO: For all functions, determine whether the connection is
  // closed first, and determine what to do if it is
  pub fn (s DB) close() !

  // columns returns the column names for the given table.
  pub fn (s DB) columns(table string) ![]string

  // commit commits the current transaction.
  pub fn (s DB) commit() !

  // create is used internally by V's ORM for processing table creation queries (DDL)
  pub fn (s DB) create(table orm.Table, fields []orm.TableField) !

  // create_table issues a "create table if not exists" command to the db.
  // It creates the table named 'table_name', with columns generated from 'columns' array.
  // The default columns type will be TEXT.
  pub fn (s DB) create_table(table_name string, columns []string) !

  // db_size returns the database file size in bytes, computed from page_count
  // and page_size.
  pub fn (s DB) db_size() !i64

  // delete is used internally by V's ORM for processing `DELETE ` queries
  pub fn (s DB) delete(table orm.Table, where orm.QueryData) !

  // drop is used internally by V's ORM for processing table destroying queries (DDL)
  pub fn (s DB) drop(table orm.Table) !

  // error_message returns a proper V error, given an integer error code received from SQLite, and a query string
  pub fn (s DB) error_message(code int, query string) IError

  // exec executes the query on the given `db`, and returns an array of all the results, or an error on failure
  pub fn (s DB) exec(query string) ![]Row

  // exec_map executes the query on the given `db`, and returns an array of maps of strings, or an error on failure
  pub fn (s DB) exec_map(query string) ![]map[string]string

  // exec_none executes a query, and returns the integer SQLite result code.
  // Use it, in case you don't expect any row results, but still want a result code.
  // e.g. for queries like these: `INSERT INTO ... VALUES (...)`
  pub fn (s DB) exec_none(query string) int

  // exec_one executes a query on the given `db`.
  // It returns either the first row from the result, if the query was successful, or an error.
  pub fn (s DB) exec_one(query string) !Row

  // exec_param executes a query with one parameter provided as a ?,
  // and returns either an error on failure, or the full result set on success
  pub fn (s DB) exec_param(query string, param string) ![]Row

  // exec_param2 executes a query with two parameters provided as ? placeholders.
  pub fn (s DB) exec_param2(query string, param string, param2 string) ![]Row

  // exec_param_many executes a query with parameters provided as ?,
  // and returns either an error on failure, or the full result set on success
  pub fn (s DB) exec_param_many(query string, params Params) ![]Row

  // execute runs a raw SQL query and returns result rows as driver-agnostic orm.Row values.
  pub fn (s DB) execute(query string) ![]orm.Row

  // get_affected_rows_count returns `sqlite changes()` meaning amount of rows affected by most recent sql query
  pub fn (s DB) get_affected_rows_count() int

  // insert is used internally by V's ORM for processing `INSERT ` queries
  pub fn (s DB) insert(table orm.Table, data orm.QueryData) !

  // journal_mode controls how the journal file is stored and processed.
  // If the command fails to execute an error is returned
  // .off: No journal record is kept. (fastest)
  // .memory: Journal record is held in memory, rather than on disk.
  // .delete: At the conclusion of a transaction, journal file is deleted.
  // .truncate: Journal file is truncated to a length of zero bytes.
  // .persist: Journal file is left in place, but the header is overwritten to indicate journal is no longer valid.
  pub fn (s DB) journal_mode(journal_mode JournalMode) !

  // last_id is used internally by V's ORM for post-processing `INSERT ` queries
  pub fn (s DB) last_id() int

  // last_insert_rowid returns last inserted rowid
  // https://www.sqlite.org/c3ref/last_insert_rowid.html
  pub fn (s DB) last_insert_rowid() i64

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

  // q_int returns a single integer value, from the first column of the result of executing `query`, or an error on failure
  pub fn (s DB) q_int(query string) !int

  // q_string returns a single string value, from the first column of the result of executing `query`, or an error on failure
  pub fn (s DB) q_string(query string) !string

  // release_savepoint releases a specified savepoint.
  pub fn (s DB) release_savepoint(savepoint string) !

  // reset returns the connection to initial state for reuse
  pub fn (s DB) reset() !

  // rollback rollbacks the current transaction.
  // It does nothing when no transaction is active, e.g. after SQLite rolled it back on an error.
  pub fn (s DB) rollback() !

  // rollback_to rollbacks to a specified savepoint.
  pub fn (s DB) rollback_to(savepoint string) !

  // savepoint create a new savepoint.
  pub fn (s DB) savepoint(savepoint string) !

  // schema returns the CREATE statement(s) for the given table, or for all
  // objects if table is empty.
  pub fn (s DB) schema(table string) !string

  // select is used internally by V's ORM for processing `SELECT ` queries
  pub fn (s DB) select(config orm.SelectConfig, data orm.QueryData, where orm.QueryData) ![][]orm.Primitive

  // str returns a text representation of the DB
  pub fn (s DB) str() string

  // synchronization_mode sets disk synchronization mode, which controls how
  // aggressively SQLite will write data to physical storage.
  // If the command fails to execute an error is returned
  // .off: No syncs at all. (fastest)
  // .normal: Sync after each sequence of critical disk operations.
  // .full: Sync after each critical disk operation (slowest).
  pub fn (s DB) synchronization_mode(sync_mode SyncMode) !

  // tables returns the names of all user tables in the database.
  pub fn (s DB) tables() ![]string

  // update is used internally by V's ORM for processing `UPDATE ` queries
  pub fn (s DB) update(table orm.Table, data orm.QueryData, where orm.QueryData) !

  // validate checks if the connection is still usable
  pub fn (s DB) validate() !bool

  // is_error checks if it is an error code.
  pub fn (s Result) is_error() bool

  // get_int returns the integer value for the given column name, or 0 if the column is not found.
  pub fn (s Row) get_int(col_name string) int

  // get_string returns the value for the given column name, or '' if the column is not found
  // or if the corresponding value index is out of range.
  pub fn (s Row) get_string(col_name string) string

  // val returns the value at `index`.
  pub fn (s Row) val(index int) string

  // values returns all row values.
  pub fn (s Row) values() []string

  // register_as_nondefault Asks sqlite to register VFS passed in receiver argument as the known VFS.
  // more info about VFS: https://www.sqlite.org/c3ref/vfs.html
  // 'not TODOs' to prevent corruption: https://sqlite.org/howtocorrupt.html
  // example VFS: https://www.sqlite.org/src/doc/trunk/src/test_demovfs.c
  pub fn (s Sqlite3_vfs) register_as_nondefault() !

  // unregister Requests sqlite to stop using VFS as passed in receiver argument
  pub fn (s Sqlite3_vfs) unregister() !

  // connect Opens the connection with a database.
  pub fn connect(path string) !DB

  // connect_full Opens connection to sqlite database. It gives more control than `open`.
  // Flags give control over readonly and create decisions. Specific VFS can be chosen.
  // Pass '' for vfs_name, if you want to use the default VFS for the current platform,
  // (which is equivalent to 'win32' on Windows, and 'unix' on !Windows systems).
  pub fn connect_full(path string, mode_flags []OpenModeFlag, vfs_name string) !DB

  // get_default_vfs Asks sqlite for default VFS instance
  pub fn get_default_vfs() !&Sqlite3_vfs

  // get_vfs Requests sqlite to return instance of VFS with given name.
  // when such vfs is not known, `none` is returned
  pub fn get_vfs(name string) !&Sqlite3_vfs

  // is_error checks if `code` is an error code.
  pub fn is_error(code int) bool

  // new_connection_pool creates a new connection pool with the given size and configuration.
  pub fn new_connection_pool(config string, size int) !ConnectionPool

  // https://www.sqlite.org/c3ref/io_methods.html
  pub struct C {
  pub:

    // version 1 and later fields
    // Structure version number (currently 3)
    iVersion i32

    // Maximum file pathname length
    mxPathname i32

    // Pointer to application-specific data
    pAppData voidptr

    // Methods for an open file
    pMethods &C.sqlite3_io_methods

    // Next registered VFS
    pNext &Sqlite3_vfs

    // Size of subclassed sqlite3_file
    szOsFile i32
    // X access stored as `Sqlite3_vfs_access_fn` on `C`.
    xAccess Sqlite3_vfs_access_fn
    // X current time stored as `Sqlite3_vfs_current_time_fn` on `C`.
    xCurrentTime Sqlite3_vfs_current_time_fn

    // version two and later only fields
    xCurrentTimeInt64 Sqlite3_vfs_current_time_i64_fn
    // X delete stored as `Sqlite3_vfs_delete_fn` on `C`.
    xDelete Sqlite3_vfs_delete_fn
    // X dl close stored as `Sqlite3_vfs_dlclose_fn` on `C`.
    xDlClose Sqlite3_vfs_dlclose_fn
    // X dl error stored as `Sqlite3_vfs_dlerror_fn` on `C`.
    xDlError Sqlite3_vfs_dlerror_fn
    // X dl open stored as `Sqlite3_vfs_dlopen_fn` on `C`.
    xDlOpen Sqlite3_vfs_dlopen_fn

    // to fn accepting void and returning
    xDlSym Sqlite3_vfs_dlsym_fn
    // X full pathname stored as `Sqlite3_vfs_fullpathname_fn` on `C`.
    xFullPathname Sqlite3_vfs_fullpathname_fn
    // X get last error stored as `Sqlite3_vfs_get_last_error_fn` on `C`.
    xGetLastError Sqlite3_vfs_get_last_error_fn
    // X get system call stored as `Sqlite3_vfs_get_system_call_fn` on `C`.
    xGetSystemCall Sqlite3_vfs_get_system_call_fn
    // X next system call stored as `Sqlite3_vfs_next_system_call_fn` on `C`.
    xNextSystemCall Sqlite3_vfs_next_system_call_fn
    // X open stored as `Sqlite3_vfs_open_fn` on `C`.
    xOpen Sqlite3_vfs_open_fn
    // X randomness stored as `Sqlite3_vfs_randomness_fn` on `C`.
    xRandomness Sqlite3_vfs_randomness_fn

    // version three and later only fields
    xSetSystemCall Sqlite3_vfs_set_system_call_fn
    // X sleep stored as `Sqlite3_vfs_sleep_fn` on `C`.
    xSleep Sqlite3_vfs_sleep_fn

    // Name of this virtual file system
    zName &char
  }
  // Represents connection pool in `db.sqlite`. Returned by `sqlite.new_connection_pool()`.
  pub struct ConnectionPool {
  }
  // Represents db in `db.sqlite`. Pass to `sqlite.ConnectionPool.release()`.
  pub struct DB {
  pub:
    // Whether `DB` is open. Example initializer: `is_open: true`. Used by `close()`.
    is_open bool
  }
  // Represents row in `db.sqlite`. Returned by `sqlite.DB.exec()` and `sqlite.DB.exec_one()`.
  pub struct Row {
  pub:
    // Names of `Row`. Used by `get_string()`.
    names []string
    // Vals of `Row`. Used by `val()` and `values()`.
    vals []string
  }
  // Represents sqlite3 transaction param in `db.sqlite`. Pass to `sqlite.DB.begin()`.
  pub struct Sqlite3TransactionParam {
  }
  // Represents stmt in `db.sqlite`. Refer to the type as `Stmt` in declarations that use this module.
  pub struct Stmt {
  }
  // Represents params in `db.sqlite`. Pass to `sqlite.DB.exec_param_many()`.
  pub type Params
  // Represents sqlite3 file in `db.sqlite`. Refer to the type as `Sqlite3_file` in declarations that use this module.
  pub type Sqlite3_file
  // Represents sqlite3 IO methods in `db.sqlite`. Refer to the type as `Sqlite3_io_methods` in declarations that use this module.
  pub type Sqlite3_io_methods
  // Represents sqlite3 vfs in `db.sqlite`. Returned by `sqlite.get_default_vfs()` and `sqlite.get_vfs()`.
  pub type Sqlite3_vfs
