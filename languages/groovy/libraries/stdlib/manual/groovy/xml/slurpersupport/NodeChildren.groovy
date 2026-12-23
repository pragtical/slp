import groovy.xml.slurpersupport.NodeChildren;

/** Use `groovy.xml.slurpersupport.NodeChildren` to access these members. */
class NodeChildren {

  /** * Builds this object into the supplied builder. * * */
  void build(GroovyObject builder);

  /** * Returns an iterator over the child nodes of this GPathResult. * */
  Iterator childNodes();

  /** * Returns the first child of this GPathResult matching the condition(s) * specified in the passed closure. * */
  GPathResult find(Closure closure);

  /** * Returns the children of this GPathResult matching the condition(s) * specified in the passed closure. * */
  GPathResult findAll(Closure closure);

  /** Returns an iterator over elements of type T. */
  Iterator iterator();

  /** * Returns the raw node iterator backing this lazy result. * * */
  Iterator nodeIterator();

  /** Throws a GroovyRuntimeException, because it is not implemented yet. */
  GPathResult parents();

  /** * Returns the size of this GPathResult. * */
  int size();

  /** * Returns the text of this GPathResult as a String. * */
  String text();

  /** * Writes this object to the given writer. * */
  Writer writeTo(Writer out);

}
