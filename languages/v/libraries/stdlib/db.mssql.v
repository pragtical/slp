// * This module wraps the ODBC C API for use with SQL Server. * It can also be used with any ODBC data source by passing a raw ODBC connection string.
module mssql

  // get_conn_str builds an ODBC connection string from the configured fields.
  pub fn (s Config) get_conn_str() string

  // close - closes the connection.
  pub fn (s Connection) close()

  // connect to db
  pub fn (s Connection) connect(conn_str string) !bool

  // query executes a sql query
  pub fn (s Connection) query(q string) !Result

  // val returns the value at `index`.
  pub fn (s Row) val(index int) string

  // values returns all row values.
  pub fn (s Row) values() []string

  // connect creates a new connection using the provided configuration.
  pub fn connect(config Config) !Connection

  // open creates a new connection using a raw ODBC connection string.
  pub fn open(conn_str string) !Connection
  // Represents config in `db.mssql`. Pass to `mssql.connect()`.
  pub struct Config {
  pub:
    // Set conn string when constructing `Config`. Used by `get_conn_str()`.
    conn_str string

    // if dbname empty, conn str will not contain Database info,
    // and it is up to the server to choose which db to connect to.
    dbname string
    // Set driver when constructing `Config`. Example initializer: `driver: 'ignored'`. Used by `get_conn_str()`.
    driver string
    // Set dsn when constructing `Config`. Used by `get_conn_str()`.
    dsn string
    // Set options when constructing `Config`. Used by `get_conn_str()`.
    options map[string]string
    // Credential passed during authentication. Avoid including it in logs or error messages. Used by `get_conn_str()`.
    password string
    // TCP or UDP endpoint number. Use the port configured on the peer rather than assuming the protocol default. Used by `get_conn_str()`.
    port int
    // Set pwd when constructing `Config`. Example initializer: `pwd: 'secret'`. Used by `get_conn_str()`.
    pwd string
    // Set server when constructing `Config`. Used by `get_conn_str()`.
    server string
    // Set uid when constructing `Config`. Example initializer: `uid: 'sa'`. Used by `get_conn_str()`.
    uid string
    // Set user when constructing `Config`. Used by `get_conn_str()`.
    user string
  }
  // Represents connection in `db.mssql`. Returned by `mssql.connect()` and `mssql.open()`.
  pub struct Connection {
  pub:
    // Conn string of `Connection`. Used by `connect()`.
    conn_str string
  }
  // Represents result in `db.mssql`. Returned by `mssql.Connection.query()`.
  pub struct Result {
  pub:
    // Names of `Result`. Iterate over `obj.names` or inspect `obj.names.len` before indexing.
    names []string

    // the number of rows affected by sql statement
    num_rows_affected int
    // Rows of `Result`. Iterate over `obj.rows` or inspect `obj.rows.len` before indexing.
    rows []Row
  }
  // Represents row in `db.mssql`. Available operations include `val` and `values`.
  pub struct Row {
  pub:
    // Vals of `Row`. Used by `val()` and `values()`.
    vals []string
  }
