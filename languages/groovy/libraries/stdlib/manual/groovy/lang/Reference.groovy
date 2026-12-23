import groovy.lang.Reference;

/** Use `groovy.lang.Reference` to access these members. */
class Reference {

  /** Returns the referenced value. */
  T get();

  /** * Retrieves a property value. * * */
  Object getProperty(String property);

  /** * Invokes the given method. * * */
  Object invokeMethod(String name, Object args);

  /** Updates the referenced value. */
  void set(T value);

  /** * Sets the given property to the new value. * * */
  void setProperty(String property, Object newValue);

}
