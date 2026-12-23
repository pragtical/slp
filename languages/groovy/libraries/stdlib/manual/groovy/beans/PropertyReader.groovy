import groovy.beans.PropertyReader;

/** Use `groovy.beans.PropertyReader` to access these members. */
class PropertyReader {

  /** Reads the named property from the supplied owner. */
  Object read(Object owner, String propertyName);

}
