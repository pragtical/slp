import groovy.util.Expando;

/** Use `groovy.util.Expando` to access these members. */
class Expando {

  /** This allows equals to be overridden by a closure field method attached to the expando object. */
  boolean equals(Object obj);

  /** Returns meta-properties representing the current dynamic properties. */
  List getMetaPropertyValues();

  /** Call `Expando.getProperties()`. */
  Map getProperties();

  /** Resolves a property from the dynamic property map before normal lookup. */
  Object getProperty(String property);

  /** This allows hashCode to be overridden by a closure field method attached to the expando object. */
  int hashCode();

  /** Invokes a declared method or a closure stored as a dynamic property. */
  Object invokeMethod(String name, Object args);

  /** Stores a dynamic property. */
  void setProperty(String property, Object newValue);

  /** This allows toString to be overridden by a closure field method attached to the expando object. */
  String toString();

}
