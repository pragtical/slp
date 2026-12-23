import groovy.xml.dom.DOMCategory;

/** Use `groovy.xml.dom.DOMCategory` to access these members. */
class DOMCategory {

  /** Appends a child element with the given name. */
  static Element appendNode(Element self, Object name);

  /** Appends a child element with the given name and optional text value. */
  static Element appendNode(Element self, Object name, String value);

  /** Appends a child element with the given name and attributes. */
  static Element appendNode(Element self, Object name, Map attributes);

  /** Appends a child element with attributes and optional text content. */
  static Element appendNode(Element self, Object name, Map attributes, String value);

  /** Returns the attributes belonging to the supplied element. */
  static NamedNodeMap attributes(Element element);

  /** Returns a breadth-first traversal view containing the element and its descendants level by level. */
  static NodeList breadthFirst(Element self);

  /** Returns the child nodes visible to DOMCategory navigation. Child elements are always included, and retained text nodes are included when they are not discarded as ignorable whitespace. */
  static NodeList children(Element self);

  /** Returns a depth-first traversal view containing the element itself followed by descendant elements. */
  static NodeList depthFirst(Element self);

  /** Resolves a GPath-style property lookup against every element in a node list. */
  static Object get(NodeList nodeList, String elementName);

  /** Resolves a GPath-style property lookup against a DOM element. Supports child element lookup, attribute access using @name, parent lookup using .., and depth-first traversal using **. */
  static Object get(Element element, String elementName);

  /** Returns the value of a named attribute from a DOM attribute map. */
  static Object get(NamedNodeMap nodeMap, String elementName);

  /** Returns a range of child nodes visible through DOMCategory navigation. Negative bounds count backward from the end of the result. */
  static NodeList getAt(Node o, IntRange r);

  /** Returns the indexed child visible through DOMCategory navigation. Negative indices count backward from the end of the result. */
  static Node getAt(Node o, int i);

  /** Returns a range of nodes from an aggregated node-list view. */
  static NodeList getAt(DOMCategory.NodeListsHolder o, IntRange r);

  /** Returns the indexed node from an aggregated node-list view. Negative indices count backward from the end of the result. */
  static Node getAt(DOMCategory.NodeListsHolder o, int i);

  /** Returns a range of nodes from a simple node-list view. */
  static NodeList getAt(DOMCategory.NodesHolder o, IntRange r);

  /** Returns the indexed node from a simple node-list view. Negative indices count backward from the end of the result. */
  static Node getAt(DOMCategory.NodesHolder o, int i);

  /** Determines whether the supplied node list is empty. */
  static boolean isEmpty(NodeList self);

  /** Call `DOMCategory.isGlobalKeepIgnorableWhitespace()`. */
  static boolean isGlobalKeepIgnorableWhitespace();

  /** Call `DOMCategory.isGlobalTrimWhitespace()`. */
  static boolean isGlobalTrimWhitespace();

  /** Copies a NodeList into a mutable List. */
  static List<Node> list(NodeList self);

  /** Returns the list of any direct String nodes of this node. */
  static List<String> localText(Element self);

  /** Returns the DOM node name used for GPath name lookups. */
  static String name(Node node);

  /** Returns the parent DOM node. */
  static Node parent(Node node);

  /** Adds sibling nodes after every element in the supplied node list. */
  static void plus(NodeList self, Closure c);

  /** Adds sibling nodes after the supplied element using the builder closure. */
  static void plus(Element self, Closure c);

  /** Performs a GPath-style property assignment on an element. Attribute assignments use the @name form; all other properties are delegated to Groovy property handling. */
  static void putAt(Element self, String property, Object value);

  /** Replaces a node with the nodes produced by the supplied builder closure. */
  static Node replaceNode(Node self, Closure c);

  /** Replaces a single selected node with the nodes produced by the supplied builder closure. */
  static Node replaceNode(DOMCategory.NodesHolder self, Closure c);

  /** Whether ignorable whitespace (e.g. whitespace between elements) is kept (default false). WARNING: this is a global setting. Altering it will affect all DOMCategory usage within the current Java process. */
  static void setGlobalKeepIgnorableWhitespace(boolean keepIgnorableWhitespace);

  /** Whether text content is trimmed (removing leading and trailing whitespace); default false. WARNING: this is a global setting. Altering it will affect all DOMCategory usage within the current Java process. It is not recommended that this is altered; instead call the trim() method on the returned text, but the flag is available to support legacy Groovy behavior. */
  static void setGlobalTrimWhitespace(boolean trimWhitespace);

  /** Sets the value of the first child text node, creating one if the element has no children. */
  static void setValue(Element self, String value);

  /** Returns the number of nodes in the supplied node list. */
  static int size(NodeList self);

  /** Returns the number of attributes in a DOM attribute map. */
  static int size(NamedNodeMap namedNodeMap);

  /** Returns the text visible from a DOM node. Text and CDATA nodes return their value directly; other nodes concatenate descendant text. */
  static String text(Node node);

  /** Concatenates the text visible from every node in the list. */
  static String text(NodeList nodeList);

  /** Renders a DOMCategory value in a GPath-friendly string form. */
  static String toString(Object o);

  /** Evaluates an XPath expression against the supplied node and returns the string result. */
  static String xpath(Node self, String expression);

  /** Evaluates an XPath expression against the supplied node. */
  static Object xpath(Node self, String expression, QName returnType);

}
