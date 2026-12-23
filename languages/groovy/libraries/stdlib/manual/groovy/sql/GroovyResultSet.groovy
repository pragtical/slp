import groovy.sql.GroovyResultSet;

/** Use `groovy.sql.GroovyResultSet` to access these members. */
class GroovyResultSet {

  /** Adds a new row to this result set */
  void add(Map values);

  /** Call the closure once for each row in the result set. */
  void eachRow(Closure closure);

  /** Supports integer-based subscript operators for accessing at numbered columns starting at zero. Negative indices are supported, they will count from the last column backwards. */
  Object getAt(int index);

  /** Gets the value of the designated column in the current row as an Object. */
  Object getAt(String columnName);

  /** Supports integer based subscript operators for updating the values of numbered columns starting at zero. Negative indices are supported, they will count from the last column backwards. */
  void putAt(int index, Object newValue);

  /** Updates the designated column with an Object value. */
  void putAt(String columnName, Object newValue);

}
