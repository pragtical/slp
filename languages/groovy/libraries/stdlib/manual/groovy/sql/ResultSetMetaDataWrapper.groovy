import groovy.sql.ResultSetMetaDataWrapper;

/** Use `groovy.sql.ResultSetMetaDataWrapper` to access these members. */
class ResultSetMetaDataWrapper {

  /** Resolves a metadata property by invoking the corresponding getter for this wrapper's column. */
  Object getProperty(String property);

  /** Invokes a metadata method after prepending this wrapper's column index. */
  Object invokeMethod(String name, Object args);

  /** Always rejects property writes because result-set metadata is read-only. */
  void setProperty(String property, Object newValue);

}
