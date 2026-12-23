import groovy.sql.Sql;

/** Use `groovy.sql.Sql` to access these members. */
class Sql {

  /** Creates a typed input parameter for JDBC type ARRAY. */
  static InParameter ARRAY(Object value);

  /** Creates a typed input parameter for JDBC type BIGINT. */
  static InParameter BIGINT(Object value);

  /** Creates a typed input parameter for JDBC type BINARY. */
  static InParameter BINARY(Object value);

  /** Creates a typed input parameter for JDBC type BIT. */
  static InParameter BIT(Object value);

  /** Creates a typed input parameter for JDBC type BLOB. */
  static InParameter BLOB(Object value);

  /** Creates a typed input parameter for JDBC type BOOLEAN. */
  static InParameter BOOLEAN(Object value);

  /** Caches the connection used while the closure is active. If the closure takes a single argument, it will be called with the connection, otherwise it will be called with no arguments. */
  void cacheConnection(@ClosureParams(value=SimpleType.class, options="java.sql.Connection")Closure closure);

  /** Caches every created preparedStatement in Closure closure Every cached preparedStatement is closed after closure has been called. If the closure takes a single argument, it will be called with the connection, otherwise it will be called with no arguments. */
  void cacheStatements(@ClosureParams(value=SimpleType.class, options="java.sql.Connection")Closure closure);

  /** Performs a stored procedure call with the given embedded parameters. */
  int call(GString gstring);

  /** Performs a stored procedure call with the given parameters, calling the closure once with all result objects. */
  void call(GString gstring, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** Performs a stored procedure call. */
  int call(String sql);

  /** Performs a stored procedure call with the given parameters. */
  int call(String sql, Object[] params);

  /** A variant of call(String, List) useful when providing the named parameters as a map. The SQL may contain :name style placeholders looked up against the map. */
  int call(String sql, Map params);

  /** A variant of call(String, List, Closure) useful when providing the named parameters as a map. The SQL may contain :name style placeholders looked up against the map. Out parameter markers (e.g. VARCHAR) can appear as map values at their named positions. */
  void call(String sql, Map params, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** Performs a stored procedure call with the given parameters. */
  int call(String sql, List<?> params);

  /** Performs a stored procedure call with the given parameters. The closure is called once with all the out parameters. */
  void call(String sql, List<?> params, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** A variant of call(String, List) useful when providing the named parameters as named arguments (Groovy named-argument syntax). */
  int call(Map params, String sql);

  /** A variant of call(String, List, Closure) useful when providing the named parameters as named arguments (Groovy named-argument syntax). */
  void call(Map params, String sql, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** Performs a stored procedure call with the given parameters, calling the closure once with all result objects, and also returning a list of lists with the rows of the ResultSet(s). */
  List<List<GroovyRowResult>> callWithAllRows(GString gstring, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** A variant of callWithAllRows(String, List, Closure) useful when providing the named parameters as a map. The SQL may contain :name style placeholders looked up against the map. */
  List<List<GroovyRowResult>> callWithAllRows(String sql, Map params, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** Performs a stored procedure call with the given parameters, calling the closure once with all result objects, and also returning a list of lists with the rows of the ResultSet(s). */
  List<List<GroovyRowResult>> callWithAllRows(String sql, List<?> params, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** A variant of callWithAllRows(String, List, Closure) useful when providing the named parameters as named arguments (Groovy named-argument syntax). */
  List<List<GroovyRowResult>> callWithAllRows(Map params, String sql, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** Performs a stored procedure call with the given parameters, calling the closure once with all result objects, and also returning the rows of the ResultSet. */
  List<GroovyRowResult> callWithRows(GString gstring, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** A variant of callWithRows(String, List, Closure) useful when providing the named parameters as a map. The SQL may contain :name style placeholders looked up against the map. */
  List<GroovyRowResult> callWithRows(String sql, Map params, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** Performs a stored procedure call with the given parameters, calling the closure once with all result objects, and also returning the rows of the ResultSet. */
  List<GroovyRowResult> callWithRows(String sql, List<?> params, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** A variant of callWithRows(String, List, Closure) useful when providing the named parameters as named arguments (Groovy named-argument syntax). */
  List<GroovyRowResult> callWithRows(Map params, String sql, @ClosureParams(value=SimpleType.class, options="java.lang.Object[]")Closure closure);

  /** Creates a typed input parameter for JDBC type CHAR. */
  static InParameter CHAR(Object value);

  /** Rewrites named or named-ordinal parameter SQL into JDBC positional form and aligns the supplied parameters with the rewritten placeholders. */
  SqlWithParams checkForNamedParams(String sql, List<?> params);

  /** Creates a typed input parameter for JDBC type CLOB. */
  static InParameter CLOB(Object value);

  /** If this SQL object was created with a Connection then this method closes the connection. If this SQL object was created from a DataSource then this method only frees any cached objects (statements in particular). */
  void close();

  /** If this SQL object was created with a Connection then this method commits the connection. If this SQL object was created from a DataSource then this method does nothing. */
  void commit();

  /** Creates a typed input parameter for JDBC type DATALINK. */
  static InParameter DATALINK(Object value);

  /** Creates a DataSet facade using the table mapping implied by the supplied type. */
  DataSet dataSet(Class<?> type);

  /** Creates a DataSet facade for the named table. */
  DataSet dataSet(String table);

  /** Creates a typed input parameter for JDBC type DATE. */
  static InParameter DATE(Object value);

  /** Creates a typed input parameter for JDBC type DECIMAL. */
  static InParameter DECIMAL(Object value);

  /** Creates a typed input parameter for JDBC type DISTINCT. */
  static InParameter DISTINCT(Object value);

  /** Creates a typed input parameter for JDBC type DOUBLE. */
  static InParameter DOUBLE(Object value);

  /** Performs the given SQL query calling the given Closure with each row of the result set. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. The query may contain GString expressions. */
  void eachRow(GString gstring, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** Performs the given SQL query calling the given Closure with each row of the result set. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. */
  void eachRow(GString gstring, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** Performs the given SQL query calling the given closure with each row of the result set starting at the provided offset, and including up to maxRows number of rows. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. In addition, the metaClosure will be called once passing in the ResultSetMetaData as argument. The query may contain GString expressions. */
  void eachRow(GString gstring, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** Performs the given SQL query calling the given closure with each row of the result set starting at the provided offset, and including up to maxRows number of rows. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. The query may contain GString expressions. */
  void eachRow(GString gstring, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** Performs the given SQL query calling the given Closure with each row of the result set. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. */
  void eachRow(String sql, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** Performs the given SQL query calling the given rowClosure with each row of the result set. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. In addition, the metaClosure will be called once passing in the ResultSetMetaData as argument. */
  void eachRow(String sql, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** Performs the given SQL query calling the given rowClosure with each row of the result set starting at the provided offset, and including up to maxRows number of rows. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. */
  void eachRow(String sql, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** Performs the given SQL query calling the given closure with each row of the result set starting at the provided offset, and including up to maxRows number of rows. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. */
  void eachRow(String sql, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** A variant of eachRow(String, java.util.List, groovy.lang.Closure) useful when providing the named parameters as a map. */
  void eachRow(String sql, Map params, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** A variant of eachRow(String, java.util.List, groovy.lang.Closure, groovy.lang.Closure) useful when providing the named parameters as a map. */
  void eachRow(String sql, Map params, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** A variant of eachRow(String, java.util.List, groovy.lang.Closure, int, int, groovy.lang.Closure) allowing the named parameters to be supplied in a map. */
  void eachRow(String sql, Map map, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** A variant of eachRow(String, java.util.List, int, int, groovy.lang.Closure) useful when providing the named parameters as a map. */
  void eachRow(String sql, Map params, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** Performs the given SQL query calling the given Closure with each row of the result set. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. The query may contain placeholder question marks which match the given list of parameters. */
  void eachRow(String sql, List<?> params, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** Performs the given SQL query calling the given Closure with each row of the result set. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. In addition, the metaClosure will be called once passing in the ResultSetMetaData as argument. The query may contain placeholder question marks which match the given list of parameters. */
  void eachRow(String sql, List<?> params, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** Performs the given SQL query calling the given rowClosure with each row of the result set starting at the provided offset, and including up to maxRows number of rows. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. */
  void eachRow(String sql, List<?> params, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** Performs the given SQL query calling the given closure with each row of the result set starting at the provided offset, and including up to maxRows number of rows. The row will be a GroovyResultSet which is a ResultSet that supports accessing the fields using property style notation and ordinal index values. The query may contain placeholder question marks which match the given list of parameters. */
  void eachRow(String sql, List<?> params, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** A variant of eachRow(String, java.util.List, groovy.lang.Closure) useful when providing the named parameters as named arguments. */
  void eachRow(Map params, String sql, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** A variant of eachRow(String, java.util.List, groovy.lang.Closure, groovy.lang.Closure) useful when providing the named parameters as named arguments. */
  void eachRow(Map params, String sql, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** A variant of eachRow(String, java.util.List, groovy.lang.Closure, int, int, groovy.lang.Closure) allowing the named parameters to be supplied as named arguments. */
  void eachRow(Map map, String sql, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure rowClosure);

  /** A variant of eachRow(String, java.util.List, int, int, groovy.lang.Closure) useful when providing the named parameters as named arguments. */
  void eachRow(Map params, String sql, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** Executes the given SQL with embedded expressions inside. Also saves the updateCount, if any, for subsequent examination. */
  boolean execute(GString gstring);

  /** Executes the given SQL with embedded expressions inside. Also calls the provided resultClosure to process any ResultSet or UpdateCount results that executing the SQL might produce. Resource handling is performed automatically where appropriate. */
  void execute(GString gstring, @ClosureParams(value=FromString.class, options={"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** Executes the given SQL with embedded expressions inside. Also calls the provided resultClosure to process any ResultSet or UpdateCount results that executing the SQL might produce. In addition, the metaClosure will be called for each result producing a ResultSet, if any, passing in the ResultSetMetaData as argument. Resource handling is performed automatically where appropriate. */
  void execute(GString gstring, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value=FromString.class, options={"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** Executes the given piece of SQL. Also saves the updateCount, if any, for subsequent examination. */
  boolean execute(String sql);

  /** Executes the given piece of SQL. Also calls the provided resultClosure to process any ResultSet or UpdateCount results that executing the SQL might produce. */
  void execute(String sql, @ClosureParams(value=FromString.class, options={"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** Executes the given piece of SQL. Also calls the provided resultClosure to process any ResultSet or UpdateCount results that executing the SQL might produce. In addition, the metaClosure will be called for each result producing a ResultSet, if any, passing in the ResultSetMetaData as argument. */
  void execute(String sql, @ClosureParams(value = SimpleType.class, options = "java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value = FromString.class, options = {"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** Executes the given piece of SQL with parameters. */
  boolean execute(String sql, Object[] params);

  /** Executes the given piece of SQL with parameters. */
  void execute(String sql, Object[] params, @ClosureParams(value=FromString.class, options={"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** Executes the given piece of SQL with parameters. */
  void execute(String sql, Object[] params, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value=FromString.class, options={"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** Executes the given piece of SQL with parameters. Also saves the updateCount, if any, for subsequent examination. */
  boolean execute(String sql, List<?> params);

  /** Executes the given piece of SQL with parameters. Also calls the provided resultClosure to process any ResultSet or UpdateCount results that executing the SQL might produce. */
  void execute(String sql, List<?> params, @ClosureParams(value=FromString.class, options={"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** Executes the given piece of SQL with parameters. Also calls the provided resultClosure to process any ResultSet or UpdateCount results that executing the SQL might produce. In addition, the metaClosure will be called for each result producing a ResultSet, if any, passing in the ResultSetMetaData as argument. */
  void execute(String sql, List<?> params, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value=FromString.class, options={"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** A variant of execute(String, java.util.List) useful when providing the named parameters as named arguments. */
  boolean execute(Map params, String sql);

  /** A variant of execute(String, java.util.List, Closure) useful when providing the named parameters as named arguments. */
  void execute(Map params, String sql, @ClosureParams(value=FromString.class, options={"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** A variant of execute(String, java.util.List, Closure, Closure) useful when providing the named parameters as named arguments. */
  void execute(Map params, String sql, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure, @ClosureParams(value=FromString.class, options={"boolean,java.util.List<groovy.sql.GroovyRowResult>", "boolean,int"})Closure resultClosure);

  /** Executes the given SQL statement (typically an INSERT statement). Use this variant when you want to receive the values of any auto-generated columns, such as an autoincrement ID field. The query may contain GString expressions. */
  List<List<Object>> executeInsert(GString gstring);

  /** Executes the given SQL statement (typically an INSERT statement). Use this variant when you want to receive the values of any auto-generated columns, such as an autoincrement ID field (or fields) and you know the column name(s) of the ID field(s). */
  List<GroovyRowResult> executeInsert(GString gstring, List<String> keyColumnNames);

  /** Executes the given SQL statement (typically an INSERT statement). Use this variant when you want to receive the values of any auto-generated columns, such as an autoincrement ID field. See executeInsert(GString) for more details. */
  List<List<Object>> executeInsert(String sql);

  /** Executes the given SQL statement (typically an INSERT statement). */
  List<List<Object>> executeInsert(String sql, Object[] params);

  /** Executes the given SQL statement (typically an INSERT statement). This variant allows you to receive the values of any auto-generated columns, such as an autoincrement ID field (or fields) when you know the column name(s) of the ID field(s). */
  List<GroovyRowResult> executeInsert(String sql, String[] keyColumnNames);

  /** Executes the given SQL statement (typically an INSERT statement). This variant allows you to receive the values of any auto-generated columns, such as an autoincrement ID field (or fields) when you know the column name(s) of the ID field(s). */
  List<GroovyRowResult> executeInsert(String sql, String[] keyColumnNames, Object[] params);

  /** Executes the given SQL statement (typically an INSERT statement). Use this variant when you want to receive the values of any auto-generated columns, such as an autoincrement ID field. The query may contain placeholder question marks which match the given list of parameters. See executeInsert(GString) for more details. */
  List<List<Object>> executeInsert(String sql, List<?> params);

  /** Executes the given SQL statement (typically an INSERT statement). Use this variant when you want to receive the values of any auto-generated columns, such as an autoincrement ID field (or fields) and you know the column name(s) of the ID field(s). The query may contain placeholder question marks which match the given list of parameters. See executeInsert(GString) for more details. */
  List<GroovyRowResult> executeInsert(String sql, List<?> params, List<String> keyColumnNames);

  /** A variant of executeInsert(String, java.util.List) useful when providing the named parameters as named arguments. */
  List<List<Object>> executeInsert(Map params, String sql);

  /** A variant of executeInsert(String, List, List) useful when providing the named parameters as named arguments. This variant allows you to receive the values of any auto-generated columns, such as an autoincrement ID field (or fields) when you know the column name(s) of the ID field(s). */
  List<GroovyRowResult> executeInsert(Map params, String sql, List<String> keyColumnNames);

  /** Executes the given SQL update with embedded expressions inside. */
  int executeUpdate(GString gstring);

  /** Executes the given SQL update. */
  int executeUpdate(String sql);

  /** Executes the given SQL update with parameters. */
  int executeUpdate(String sql, Object[] params);

  /** Executes the given SQL update with parameters. */
  int executeUpdate(String sql, List<?> params);

  /** A variant of executeUpdate(String, java.util.List) useful when providing the named parameters as named arguments. */
  int executeUpdate(Map params, String sql);

  /** When using GString SQL queries, allows a variable to be expanded in the Sql string rather than representing an sql parameter. */
  static ExpandedVariable expand(Object object);

  /** Performs the given SQL query and return the first row of the result set. The query may contain GString expressions. */
  GroovyRowResult firstRow(GString gstring);

  /** Performs the given SQL query and return the first row of the result set. */
  GroovyRowResult firstRow(String sql);

  /** Performs the given SQL query and return the first row of the result set. */
  GroovyRowResult firstRow(String sql, Object[] params);

  /** Performs the given SQL query and return the first row of the result set. The query may contain placeholder question marks which match the given list of parameters. */
  GroovyRowResult firstRow(String sql, List<?> params);

  /** A variant of firstRow(String, java.util.List) useful when providing the named parameters as named arguments. */
  GroovyRowResult firstRow(Map params, String sql);

  /** Creates a typed input parameter for JDBC type FLOAT. */
  static InParameter FLOAT(Object value);

  /** If this instance was created with a single Connection then the connection is returned. Otherwise if this instance was created with a DataSource then this method returns null */
  Connection getConnection();

  /** Returns the DataSource backing this instance. */
  DataSource getDataSource();

  /** Gets the resultSetConcurrency for statements created using the connection. */
  int getResultSetConcurrency();

  /** Gets the resultSetHoldability for statements created using the connection. */
  int getResultSetHoldability();

  /** Gets the resultSetType for statements created using the connection. */
  int getResultSetType();

  /** The maximum number of statements kept when cacheStatements is on. A value of 0 or less means unbounded. Defaults to 256, or the groovy.sql.statement.cache.size system property. A cache keyed on the SQL text grows once per distinct text, so a query whose text varies — an inList expanding to a different placeholder count per call — will fill an unbounded cache; the bound keeps that in check by evicting and closing the least recently used statement. */
  int getStatementCacheSize();

  /** Call `Sql.getUpdateCount()`. */
  int getUpdateCount();

  /** Resolves the positional parameter list required by a named-parameter query. */
  List<Object> getUpdatedParams(List<?> params, List<Tuple> indexPropList);

  /** Create a new InParameter */
  static InParameter in(int type, Object value);

  /** Wraps a collection so that it expands to a comma-separated list of positional placeholders when bound to a SQL IN clause. */
  static InListParameter inList(Collection<?> values);

  /** Create an inout parameter using this in parameter. */
  static InOutParameter inout(InParameter in);

  /** Creates a typed input parameter for JDBC type INTEGER. */
  static InParameter INTEGER(Object value);

  /** Call `Sql.isCacheNamedQueries()`. */
  boolean isCacheNamedQueries();

  /** Call `Sql.isCacheStatements()`. */
  boolean isCacheStatements();

  /** Call `Sql.isEnableNamedQueries()`. */
  boolean isEnableNamedQueries();

  /** Returns true if the current Sql object is currently executing a withBatch method call. */
  boolean isWithinBatch();

  /** Creates a typed input parameter for JDBC type JAVA_OBJECT. */
  static InParameter JAVA_OBJECT(Object value);

  /** Attempts to load the JDBC driver on the thread, current or system class loaders */
  static void loadDriver(String driverClassName);

  /** Creates a typed input parameter for JDBC type LONGVARBINARY. */
  static InParameter LONGVARBINARY(Object value);

  /** Creates a typed input parameter for JDBC type LONGVARCHAR. */
  static InParameter LONGVARCHAR(Object value);

  /** Creates a new Sql instance given a JDBC connection URL. */
  static Sql newInstance(String url);

  /** Creates a new Sql instance given a JDBC connection URL and a driver class name. */
  static Sql newInstance(String url, String driverClassName);

  /** Creates a new Sql instance given a JDBC connection URL, a username and a password. */
  static Sql newInstance(String url, String user, String password);

  /** Creates a new Sql instance given a JDBC connection URL, a username, a password and a driver class name. */
  static Sql newInstance(String url, String user, String password, String driverClassName);

  /** Creates a new Sql instance given a JDBC connection URL and some properties. */
  static Sql newInstance(String url, Properties properties);

  /** Creates a new Sql instance given a JDBC connection URL, some properties and a driver class name. */
  static Sql newInstance(String url, Properties properties, String driverClassName);

  /** Creates a new Sql instance given parameters in a Map. Recognized keys for the Map include: */
  static Sql newInstance(@NamedParam(value = "url", type = String.class, required = true)@NamedParam(value = "properties", type = Properties.class)@NamedParam(value = "driverClassName", type = String.class)@NamedParam(value = "driver", type = String.class)@NamedParam(value = "user", type = String.class)@NamedParam(value = "password", type = String.class)@NamedParam(value = "cacheNamedQueries", type = Boolean.class)@NamedParam(value = "cacheStatements", type = Boolean.class)@NamedParam(value = "enableNamedQueries", type = Boolean.class)@NamedParam(value = "resultSetConcurrency", type = Integer.class)@NamedParam(value = "resultSetHoldability", type = Integer.class)@NamedParam(value = "resultSetType", type = Integer.class)Map<String, Object> args);

  /** Creates a typed input parameter for JDBC type NULL. */
  static InParameter NULL(Object value);

  /** Creates a typed input parameter for JDBC type NUMERIC. */
  static InParameter NUMERIC(Object value);

  /** Creates a typed input parameter for JDBC type OTHER. */
  static InParameter OTHER(Object value);

  /** Create a new OutParameter */
  static OutParameter out(int type);

  /** Call `Sql.preCheckForNamedParams(String sql)`. */
  @Deprecatedpublic SqlWithParams preCheckForNamedParams(String sql);

  /** Performs the given SQL query, which should return a single ResultSet object. The given closure is called with the ResultSet as its argument. The query may contain GString expressions. */
  void query(GString gstring, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSet")Closure closure);

  /** Performs the given SQL query, which should return a single ResultSet object. The given closure is called with the ResultSet as its argument. */
  void query(String sql, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSet")Closure closure);

  /** A variant of query(String, java.util.List, groovy.lang.Closure) useful when providing the named parameters as a map. */
  void query(String sql, Map map, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSet")Closure closure);

  /** Performs the given SQL query, which should return a single ResultSet object. The given closure is called with the ResultSet as its argument. The query may contain placeholder question marks which match the given list of parameters. */
  void query(String sql, List<?> params, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSet")Closure closure);

  /** A variant of query(String, java.util.List, groovy.lang.Closure) useful when providing the named parameters as named arguments. */
  void query(Map map, String sql, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSet")Closure closure);

  /** Creates a typed input parameter for JDBC type REAL. */
  static InParameter REAL(Object value);

  /** Creates a typed input parameter for JDBC type REF. */
  static InParameter REF(Object value);

  /** Create a new ResultSetOutParameter */
  static ResultSetOutParameter resultSet(int type);

  /** If this SQL object was created with a Connection then this method rolls back the connection. If this SQL object was created from a DataSource then this method does nothing. */
  void rollback();

  /** Performs the given SQL query and return the rows of the result set. The query may contain GString expressions. */
  List<GroovyRowResult> rows(GString gstring);

  /** Performs the given SQL query and return the rows of the result set. In addition, the metaClosure will be called once passing in the ResultSetMetaData as argument. The query may contain GString expressions. */
  List<GroovyRowResult> rows(GString gstring, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** Performs the given SQL query and return a "page" of rows from the result set. A page is defined as starting at a 1-based offset, and containing a maximum number of rows. The query may contain GString expressions. */
  List<GroovyRowResult> rows(GString sql, int offset, int maxRows);

  /** Performs the given SQL query and return a "page" of rows from the result set. A page is defined as starting at a 1-based offset, and containing a maximum number of rows. In addition, the metaClosure will be called once passing in the ResultSetMetaData as argument. The query may contain GString expressions. */
  List<GroovyRowResult> rows(GString gstring, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** Performs the given SQL query and return the rows of the result set. */
  List<GroovyRowResult> rows(String sql);

  /** Performs the given SQL query and return the rows of the result set. In addition, the metaClosure will be called once passing in the ResultSetMetaData as argument. */
  List<GroovyRowResult> rows(String sql, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** Performs the given SQL query and return a "page" of rows from the result set. A page is defined as starting at a 1-based offset, and containing a maximum number of rows. */
  List<GroovyRowResult> rows(String sql, int offset, int maxRows);

  /** Performs the given SQL query and return a "page" of rows from the result set. A page is defined as starting at a 1-based offset, and containing a maximum number of rows. In addition, the metaClosure will be called once passing in the ResultSetMetaData as argument. */
  List<GroovyRowResult> rows(String sql, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** Performs the given SQL query and return the rows of the result set. */
  List<GroovyRowResult> rows(String sql, Object[] params);

  /** Performs the given SQL query and return the rows of the result set. */
  List<GroovyRowResult> rows(String sql, Object[] params, int offset, int maxRows);

  /** A variant of rows(String, java.util.List, groovy.lang.Closure) useful when providing the named parameters as a map. */
  List<GroovyRowResult> rows(String sql, Map params, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** A variant of rows(String, java.util.List, int, int) useful when providing the named parameters as a map. */
  List<GroovyRowResult> rows(String sql, Map params, int offset, int maxRows);

  /** A variant of rows(String, java.util.List, int, int, groovy.lang.Closure) useful when providing the named parameters as a map. */
  List<GroovyRowResult> rows(String sql, Map params, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** Performs the given SQL query and return the rows of the result set. The query may contain placeholder question marks which match the given list of parameters. */
  List<GroovyRowResult> rows(String sql, List<?> params);

  /** Performs the given SQL query and return the rows of the result set. In addition, the metaClosure will be called once passing in the ResultSetMetaData as argument. The query may contain placeholder question marks which match the given list of parameters. */
  List<GroovyRowResult> rows(String sql, List<?> params, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** Performs the given SQL query and return a "page" of rows from the result set. A page is defined as starting at a 1-based offset, and containing a maximum number of rows. The query may contain placeholder question marks which match the given list of parameters. */
  List<GroovyRowResult> rows(String sql, List<?> params, int offset, int maxRows);

  /** Performs the given SQL query and return a "page" of rows from the result set. A page is defined as starting at a 1-based offset, and containing a maximum number of rows. In addition, the metaClosure will be called once passing in the ResultSetMetaData as argument. The query may contain placeholder question marks which match the given list of parameters. */
  List<GroovyRowResult> rows(String sql, List<?> params, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** A variant of rows(String, java.util.List) useful when providing the named parameters as named arguments. */
  List<GroovyRowResult> rows(Map params, String sql);

  /** A variant of rows(String, java.util.List, groovy.lang.Closure) useful when providing the named parameters as named arguments. */
  List<GroovyRowResult> rows(Map params, String sql, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** A variant of rows(String, java.util.List, int, int) useful when providing the named parameters as named arguments. */
  List<GroovyRowResult> rows(Map params, String sql, int offset, int maxRows);

  /** A variant of rows(String, java.util.List, int, int, groovy.lang.Closure) useful when providing the named parameters as named arguments. */
  List<GroovyRowResult> rows(Map params, String sql, int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="java.sql.ResultSetMetaData")Closure metaClosure);

  /** Enables named query caching. if cacheNamedQueries is true, cache is created and processed named queries will be cached. if cacheNamedQueries is false, no caching will occur saving memory at the cost of additional processing time. */
  void setCacheNamedQueries(boolean cacheNamedQueries);

  /** Enables statement caching. if cacheStatements is true, cache is created and all created prepared statements will be cached. if cacheStatements is false, all cached statements will be properly closed. */
  void setCacheStatements(boolean cacheStatements);

  /** Enables named query support: */
  void setEnableNamedQueries(boolean enableNamedQueries);

  /** Sets the resultSetConcurrency for statements created using the connection. May cause SQLFeatureNotSupportedException exceptions to occur if the underlying database doesn't support the requested concurrency value. */
  void setResultSetConcurrency(int resultSetConcurrency);

  /** Sets the resultSetHoldability for statements created using the connection. May cause SQLFeatureNotSupportedException exceptions to occur if the underlying database doesn't support the requested holdability value. */
  void setResultSetHoldability(int resultSetHoldability);

  /** Sets the resultSetType for statements created using the connection. May cause SQLFeatureNotSupportedException exceptions to occur if the underlying database doesn't support the requested type value. */
  void setResultSetType(int resultSetType);

  /** Sets the maximum number of statements kept when cacheStatements is on; see getStatementCacheSize(). Lowering it below the current number of cached statements takes effect as statements are next used and evicted, not immediately. */
  void setStatementCacheSize(int statementCacheSize);

  /** Creates a typed input parameter for JDBC type SMALLINT. */
  static InParameter SMALLINT(Object value);

  /** Creates a typed input parameter for JDBC type STRUCT. */
  static InParameter STRUCT(Object value);

  /** Creates a typed input parameter for JDBC type TIME. */
  static InParameter TIME(Object value);

  /** Creates a typed input parameter for JDBC type TIMESTAMP. */
  static InParameter TIMESTAMP(Object value);

  /** Creates a typed input parameter for JDBC type TINYINT. */
  static InParameter TINYINT(Object value);

  /** Creates a typed input parameter for JDBC type VARBINARY. */
  static InParameter VARBINARY(Object value);

  /** Creates a typed input parameter for JDBC type VARCHAR. */
  static InParameter VARCHAR(Object value);

  /** Performs the closure (containing batch operations) within a batch. Uses a batch size of zero, i.e. no automatic partitioning of batches. */
  int[] withBatch(@ClosureParams(value=SimpleType.class, options="groovy.sql.BatchingStatementWrapper")Closure closure);

  /** Performs the closure (containing batch operations) within a batch using a given batch size. */
  int[] withBatch(int batchSize, @ClosureParams(value=SimpleType.class, options="groovy.sql.BatchingStatementWrapper")Closure closure);

  /** Performs the closure (containing batch operations specific to an associated prepared statement) within a batch using a given batch size. */
  int[] withBatch(int batchSize, String sql, @ClosureParams(value=SimpleType.class, options="groovy.sql.BatchingPreparedStatementWrapper")Closure closure);

  /** Performs the closure (containing batch operations specific to an associated prepared statement) within a batch. Uses a batch size of zero, i.e. no automatic partitioning of batches. */
  int[] withBatch(String sql, @ClosureParams(value=SimpleType.class, options="groovy.sql.BatchingPreparedStatementWrapper")Closure closure);

  /** Allows a closure to be passed in which acts as a hook for JDBC statements before they are closed. It can be used to do things like check SQL warnings, e.g.: */
  void withCleanupStatement(@ClosureParams(value=SimpleType.class, options="java.sql.Statement")Closure cleanupStatement);

  /** Invokes a closure passing it a new Sql instance created from the given JDBC connection URL. The created connection will be closed if required. */
  static void withInstance(String url, @ClosureParams(value=SimpleType.class, options="groovy.sql.Sql")Closure c);

  /** Invokes a closure passing it a new Sql instance created from the given JDBC connection URL. The created connection will be closed if required. */
  static void withInstance(String url, String driverClassName, @ClosureParams(value=SimpleType.class, options="groovy.sql.Sql")Closure c);

  /** Invokes a closure passing it a new Sql instance created from the given JDBC connection URL, user and password. The created connection will be closed if required. */
  static void withInstance(String url, String user, String password, @ClosureParams(value=SimpleType.class, options="groovy.sql.Sql")Closure c);

  /** Invokes a closure passing it a new Sql instance created from the given JDBC connection URL. The created connection will be closed if required. */
  static void withInstance(String url, String user, String password, String driverClassName, @ClosureParams(value=SimpleType.class, options="groovy.sql.Sql")Closure c);

  /** Invokes a closure passing it a new Sql instance created from the given JDBC connection URL and properties. The created connection will be closed if required. */
  static void withInstance(String url, Properties properties, @ClosureParams(value=SimpleType.class, options="groovy.sql.Sql")Closure c);

  /** Invokes a closure passing it a new Sql instance created from the given JDBC connection URL, properties and driver classname. The created connection will be closed if required. */
  static void withInstance(String url, Properties properties, String driverClassName, @ClosureParams(value=SimpleType.class, options="groovy.sql.Sql")Closure c);

  /** Invokes a closure passing it a new Sql instance created from the given map of arguments. The created connection will be closed if required. */
  static void withInstance(@NamedParam(value = "url", type = String.class, required = true)@NamedParam(value = "properties", type = Properties.class)@NamedParam(value = "driverClassName", type = String.class)@NamedParam(value = "driver", type = String.class)@NamedParam(value = "user", type = String.class)@NamedParam(value = "password", type = String.class)@NamedParam(value = "cacheNamedQueries", type = Boolean.class)@NamedParam(value = "cacheStatements", type = Boolean.class)@NamedParam(value = "enableNamedQueries", type = Boolean.class)@NamedParam(value = "resultSetConcurrency", type = Integer.class)@NamedParam(value = "resultSetHoldability", type = Integer.class)@NamedParam(value = "resultSetType", type = Integer.class)Map<String, Object> args, @ClosureParams(value=SimpleType.class, options="groovy.sql.Sql")Closure c);

  /** Allows a closure to be passed in to configure the JDBC statements before they are executed. It can be used to do things like set the query size etc. When this method is invoked, the supplied closure is saved. Statements subsequently created from other methods will then be configured using this closure. The statement being configured is passed into the closure as its single argument, e.g.: */
  void withStatement(@ClosureParams(value=SimpleType.class, options="java.sql.Statement")Closure configureStatement);

  /** Performs the closure within a transaction using a cached connection. If the closure takes a single argument, it will be called with the connection, otherwise it will be called with no arguments. */
  void withTransaction(@ClosureParams(value=SimpleType.class, options="java.sql.Connection")Closure closure);

}
