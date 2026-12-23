import groovy.beans.DefaultPropertyAccessor;

/** Use `groovy.beans.DefaultPropertyAccessor` to access these members. */
class DefaultPropertyAccessor {

  /** * Reads the named property from the supplied owner. * * */
  Object read(Object owner, String propertyName);

  /** * Writes the named property on the supplied owner. * * */
  void write(Object owner, String propertyName, Object value);

}
