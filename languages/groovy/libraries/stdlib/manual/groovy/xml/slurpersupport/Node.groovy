import groovy.xml.slurpersupport.Node;

/** Use `groovy.xml.slurpersupport.Node` to access these members. */
class Node {

  /** Adds an object as a new child to this Node. */
  void addChild(Object child);

  /** Returns a map of the attributes of this Node. */
  Map attributes();

  /** Rebuilds this node through the streaming markup infrastructure. */
  void build(GroovyObject builder, Map namespaceMap, Map<String, String> namespaceTagHints);

  /** Returns an iterator over the child nodes of this Node. */
  Iterator childNodes();

  /** Returns a list of the children of this Node. */
  List children();

  /** Returns the list of any direct String nodes of this node. */
  List<String> localText();

  /** Returns the name of this Node. */
  String name();

  /** Returns the URI of the namespace of this Node. */
  String namespaceURI();

  /** Returns the parent of this Node. */
  Node parent();

  /** Queues a lazy replacement for this node. */
  void replaceNode(Closure replacementClosure, GPathResult result);

  /** Returns a string containing the text of the children of this Node. */
  String text();

  /** * Writes this object to the given writer. * */
  Writer writeTo(Writer out);

}
