import groovy.util.Node;

/** Use `groovy.util.Node` to access these members. */
class Node {

  /** Appends a child to the current node. */
  boolean append(Node child);

  /** Creates a new node as a child of the current node. */
  Node appendNode(Object name);

  /** Creates a new node as a child of the current node. */
  Node appendNode(Object name, Object value);

  /** Creates a new node as a child of the current node. */
  Node appendNode(Object name, Map attributes);

  /** Creates a new node as a child of the current node. */
  Node appendNode(Object name, Map attributes, Object value);

  /** Provides lookup of attributes by key. */
  Object attribute(Object key);

  /** Returns a Map of the attributes of the node or an empty Map if the node does not have any attributes. */
  Map attributes();

  /** Provides a collection of all the nodes in the tree using a breadth-first preorder traversal. */
  List breadthFirst();

  /** Provides a collection of all the nodes in the tree using a breadth-first traversal. */
  List breadthFirst(boolean preorder);

  /** Calls the provided closure for all the nodes in the tree using a breadth-first preorder traversal. */
  void breadthFirst(Closure c);

  /** Calls the provided closure for all the nodes in the tree using a breadth-first traversal. A boolean 'preorder' options is supported. */
  void breadthFirst(Map<String, Object> options, Closure c);

  /** Returns a List of the nodes children. */
  List children();

  /** Creates a new Node with the same name, no parent, shallow cloned attributes and if the value is a NodeList, a (deep) clone of those nodes. */
  Object clone();

  /** Provides a collection of all the nodes in the tree using a depth-first preorder traversal. */
  List depthFirst();

  /** Provides a collection of all the nodes in the tree using a depth-first traversal. */
  List depthFirst(boolean preorder);

  /** Provides a collection of all the nodes in the tree using a depth-first preorder traversal. */
  void depthFirst(Closure c);

  /** Provides a collection of all the nodes in the tree using a depth-first traversal. A boolean 'preorder' options is supported. */
  void depthFirst(Map<String, Object> options, Closure c);

  /** Provides lookup of elements by non-namespaced name */
  Object get(String key);

  /** Provides lookup of elements by QName. */
  NodeList getAt(QName name);

  /** Returns an Iterator of the children of the node. */
  Iterator iterator();

  /** Returns the list of any direct String nodes of this node. */
  List<String> localText();

  /** Returns an Object representing the name of the node. */
  Object name();

  /** Returns the parent of the node. */
  Node parent();

  /** Adds sibling nodes (defined using builder-style notation via a Closure) after the current node. */
  void plus(Closure c);

  /** Writes the node to the specified PrintWriter. */
  void print(PrintWriter out);

  /** Removes a child of the current node. */
  boolean remove(Node child);

  /** Replaces the current node with nodes defined using builder-style notation via a Closure. */
  Node replaceNode(Closure c);

  /** Replaces the current node with the supplied node. */
  Node replaceNode(Node n);

  /** Adds or replaces the value of the node. */
  void setValue(Object value);

  /** Returns the textual representation of the current node and all its child nodes. */
  String text();

  /** Converts the text of this GPathResult to a BigDecimal object. */
  BigDecimal toBigDecimal();

  /** Converts the text of this GPathResult to a BigInteger object. */
  BigInteger toBigInteger();

  /** Converts the text of this GPathResult to a Double object. */
  Double toDouble();

  /** Converts the text of this GPathResult to a Float object. */
  Float toFloat();

  /** Converts the text of this GPathResult to an Integer object. */
  Integer toInteger();

  /** Converts the text of this GPathResult to a Long object. */
  Long toLong();

  /** Converts this Node tree into a nested Map<String, Object>. */
  Map<String, Object> toMap();

  /** Returns a string representation of the object. */
  String toString();

  /** Returns an Object representing the value of the node. */
  Object value();

}
