import groovy.lang.GroovyObject;

/** Use `groovy.lang.GroovyObject` to access these members. */
class GroovyObject {

  /** Returns the metaclass for a given class. */
  MetaClass getMetaClass();

  /** Allows the MetaClass to be replaced with a derived implementation. */
  void setMetaClass(MetaClass metaClass);

}
