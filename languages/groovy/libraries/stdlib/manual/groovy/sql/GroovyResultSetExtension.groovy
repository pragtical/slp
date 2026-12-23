import groovy.sql.GroovyResultSetExtension;

/** Use `groovy.sql.GroovyResultSetExtension` to access these members. */
class GroovyResultSetExtension {

  /** Adds a new row to the result set */
  void add(Map values);

  /** Call the closure once for each row in the result set. */
  void eachRow(Closure closure);

  /** Supports integer based subscript operators for accessing at numbered columns starting at zero. Negative indices are supported, they will count from the last column backwards. */
  Object getAt(int index);

  /** Gets the value of the designated column in the current row of as an Object. */
  Object getProperty(String columnName);

  /** Delegates the method call to the underlying ResultSet. */
  Object invokeMethod(String name, Object args);

  /** Moves the cursor down one row from its current position. A getResultSet() cursor is initially positioned before the first row; the first call to the method next makes the first row the current row; the second call makes the second row the current row, and so on. */
  boolean next();

  /** Moves the cursor to the previous row in this getResultSet() object. */
  boolean previous();

  /** Supports integer based subscript operators for updating the values of numbered columns starting at zero. Negative indices are supported, they will count from the last column backwards. */
  void putAt(int index, Object newValue);

  /** Updates the designated column with an Object value. */
  void setProperty(String columnName, Object newValue);

  /** Returns a string representation of the current row. */
  String toString();

}
