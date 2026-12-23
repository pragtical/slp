import groovy.sql.BatchingPreparedStatementWrapper;

/** Use `groovy.sql.BatchingPreparedStatementWrapper` to access these members. */
class BatchingPreparedStatementWrapper {

  /** Adds one parameter set to the batch using varargs-style arguments. */
  void addBatch(Object[] parameters);

  /** Adds one parameter set to the batch. */
  void addBatch(List<Object> parameters);

}
