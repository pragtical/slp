import groovy.xml.slurpersupport.NodeChild;

/** Use `groovy.xml.slurpersupport.NodeChild` to access these members. */
class NodeChild {

  /** Returns a map containing all attributes of the Node of this NodeChild. */
  Map attributes();

  /** * Builds this object into the supplied builder. * * */
  void build(GroovyObject builder);

  /** * Returns an iterator over the child nodes of this GPathResult. * */
  Iterator childNodes();

  /** * Returns the first child of this GPathResult matching the condition(s) * specified in the passed closure. * */
  GPathResult find(Closure closure);

  /** * Returns the children of this GPathResult matching the condition(s) * specified in the passed closure. * */
  GPathResult findAll(Closure closure);

  /** * Supports the subscript operator for a GPathResult. * */
  Object getAt(int index);

  /** Returns an iterator over elements of type T. */
  Iterator iterator();

  /** Returns the list of any direct String nodes of this NodeChild. */
  List<String> localText();

  /** Returns the URI of the namespace of this NodeChild. */
  String namespaceURI();

  /** * Returns the raw node iterator backing this lazy result. * * */
  Iterator nodeIterator();

  /** * Returns as GPathResult with the parent nodes of the current GPathResult * * */
  GPathResult parent();

  /** Throws a GroovyRuntimeException, because this method is not implemented yet. */
  GPathResult parents();

  /** * Returns the size of this GPathResult. * */
  int size();

  /** * Returns the text of this GPathResult as a String. * */
  String text();

  /** * Writes this object to the given writer. * */
  Writer writeTo(Writer out);

}
