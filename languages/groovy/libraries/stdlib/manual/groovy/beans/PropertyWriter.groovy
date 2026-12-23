import groovy.beans.PropertyWriter;

/** Use `groovy.beans.PropertyWriter` to access these members. */
class PropertyWriter {

  /** Writes the named property on the supplied owner. */
  void write(Object owner, String propertyName, Object value);

}
