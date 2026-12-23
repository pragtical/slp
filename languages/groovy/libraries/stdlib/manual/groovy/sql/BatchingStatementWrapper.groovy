import groovy.sql.BatchingStatementWrapper;

/** Use `groovy.sql.BatchingStatementWrapper` to access these members. */
class BatchingStatementWrapper {

  /** Adds a SQL command to the current batch, composed from a GString. */
  void addBatch(GString sql);

  /** Adds a SQL command to the current batch. */
  void addBatch(String sql);

  /** Clears the current batch and resets this wrapper's batch bookkeeping. */
  void clearBatch();

  /** Closes the wrapped statement. */
  void close();

  /** Executes any pending batched commands and returns the aggregated update counts. */
  int[] executeBatch();

  /** Delegates unknown method calls to the wrapped Statement. */
  Object invokeMethod(String name, Object args);

}
