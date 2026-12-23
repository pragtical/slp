import groovy.sql.DataSet;

/** Use `groovy.sql.DataSet` to access these members. */
class DataSet {

  /** Adds the provided map of key-value pairs as a new row in the table represented by this DataSet. */
  void add(Map<String, Object> map);

  /** * Caches the connection used while the closure is active. * If the closure takes a single argument, it will be called * with the connection, otherwise it will be called with no arguments. * * */
  void cacheConnection(Closure closure);

  /** Closes this DataSet and its backing Sql resources. */
  void close();

  /** * If this SQL object was created with a Connection then this method commits * the connection. If this SQL object was created from a DataSource then * this method does nothing. * * */
  void commit();

  /** create a subset of the original dataset. */
  DataSet createView(Closure criteria);

  /** Calls the provided closure for each of the rows of the table represented by this DataSet. */
  void each(@ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** Calls the provided closure for a "page" of rows from the table represented by this DataSet. A page is defined as starting at a 1-based offset, and containing a maximum number of rows. */
  void each(int offset, int maxRows, @ClosureParams(value=SimpleType.class, options="groovy.sql.GroovyResultSet")Closure closure);

  /** Return a lazy-implemented filtered view of this DataSet. */
  DataSet findAll(Closure where);

  /** Returns the first row from a DataSet's underlying table */
  Object firstRow();

  /** Returns the positional parameter values corresponding to getSql(). */
  List<Object> getParameters();

  /** Returns the lazily assembled SQL query represented by this DataSet. */
  String getSql();

  /** Return a lazy-implemented reverse-ordered view of this DataSet. */
  DataSet reverse();

  /** * If this SQL object was created with a Connection then this method rolls back * the connection. If this SQL object was created from a DataSource then * this method does nothing. * * */
  void rollback();

  /** Returns a List of all the rows from the DataSet. */
  List rows();

  /** Returns a "page" of the rows from the table a DataSet represents. A page is defined as starting at a 1-based offset, and containing a maximum number of rows. */
  List rows(int offset, int maxRows);

  /** Return a lazy-implemented re-ordered view of this DataSet. */
  DataSet sort(Closure sort);

  /** Performs the closure (containing batch operations) within a batch. Uses a batch size of zero, i.e. no automatic partitioning of batches. */
  int[] withBatch(Closure closure);

  /** Performs the closure (containing batch operations) within a batch. For example: */
  int[] withBatch(int batchSize, Closure closure);

  /** * Performs the closure within a transaction using a cached connection. * If the closure takes a single argument, it will be called * with the connection, otherwise it will be called with no arguments. * * */
  void withTransaction(Closure closure);

}
