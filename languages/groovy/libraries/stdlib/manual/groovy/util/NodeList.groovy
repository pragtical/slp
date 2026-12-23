import groovy.util.NodeList;

/** Use `groovy.util.NodeList` to access these members. */
class NodeList {

  /** Creates a new NodeList containing the same elements as the original (but cloned in the case of Nodes). */
  Object clone();

  /** Provides lookup of elements by QName. */
  NodeList getAt(QName name);

  /** Provides lookup of elements by non-namespaced name. */
  NodeList getAt(String name);

  /** Appends sibling nodes after each node in this list. */
  void plus(Closure c);

  /** Replaces the sole node in this list using the supplied builder closure. */
  Node replaceNode(Closure c);

  /** Returns the text value of all of the elements in the collection. */
  String text();

}
