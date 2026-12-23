import groovy.xml.slurpersupport.Attribute;

/** Use `groovy.xml.slurpersupport.Attribute` to access these members. */
class Attribute {

  /** * Builds this object into the supplied builder. * * */
  void build(GroovyObject builder);

  /** Throws a GroovyRuntimeException, because an attribute can have no children. */
  Iterator childNodes();

  /** * Returns the first child of this GPathResult matching the condition(s) * specified in the passed closure. * */
  GPathResult find(Closure closure);

  /** * Returns the children of this GPathResult matching the condition(s) * specified in the passed closure. * */
  GPathResult findAll(Closure closure);

  /** Returns an iterator over elements of type T. */
  Iterator iterator();

  /** Returns this attribute name without the leading @ used in GPath selectors. */
  String name();

  /** Returns the URI of the namespace of this Attribute. */
  String namespaceURI();

  /** * Returns the raw node iterator backing this lazy result. * * */
  Iterator nodeIterator();

  /** Throws a GroovyRuntimeException, because this method is not implemented yet. */
  GPathResult parents();

  /** Returns the size of this Attribute, which is always 1. */
  int size();

  /** Returns the value of this Attribute. */
  String text();

  /** * Writes this object to the given writer. * */
  Writer writeTo(Writer out);

}
