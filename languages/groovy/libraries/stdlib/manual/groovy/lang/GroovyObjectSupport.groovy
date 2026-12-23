import groovy.lang.GroovyObjectSupport;

/** Use `groovy.lang.GroovyObjectSupport` to access these members. */
class GroovyObjectSupport {

  /** * Returns the metaclass for a given class. * * */
  MetaClass getMetaClass();

  /** * Allows the MetaClass to be replaced with a derived implementation. * * */
  void setMetaClass(MetaClass metaClass);

}
