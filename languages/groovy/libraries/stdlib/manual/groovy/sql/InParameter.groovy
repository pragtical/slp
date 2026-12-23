import groovy.sql.InParameter;

/** Use `groovy.sql.InParameter` to access these members. */
class InParameter {

  /** The JDBC data type. */
  int getType();

  /** The object holding the data value. */
  Object getValue();

}
