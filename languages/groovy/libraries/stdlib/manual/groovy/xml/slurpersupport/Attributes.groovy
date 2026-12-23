import groovy.xml.slurpersupport.Attributes;

/** Use `groovy.xml.slurpersupport.Attributes` to access these members. */
class Attributes {

  /** * Builds this object into the supplied builder. * * */
  void build(GroovyObject builder);

  /** Throws a GroovyRuntimeException, because attributes can have no children. */
  Iterator childNodes();

  /** * Returns the children of this GPathResult matching the condition(s) * specified in the passed closure. * */
  GPathResult findAll(Closure closure);

  /** Returns an iterator over elements of type T. */
  Iterator iterator();

  /** * Creates a list of objects representing this GPathResult. * * */
  List list();

  /** Returns the selected attribute name without the leading @. */
  String name();

  /** * Returns the raw node iterator backing this lazy result. * * */
  Iterator nodeIterator();

  /** * Throws a GroovyRuntimeException, because it is not implemented yet. */
  GPathResult parents();

  /** * Returns the text of this GPathResult as a String. * */
  String text();

  /** * Writes this object to the given writer. * */
  Writer writeTo(Writer out);

}
