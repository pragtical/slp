/**
 * The DOM **`Node`** interface is an abstract base class upon which many other DOM API objects are based, thus letting those object types be used similarly and often interchangeably. As an abstract class, there is no such thing as a plain Node object. All objects that implement Node functionality are based on one of its subclasses. Most notable are Document, Element, and DocumentFragment.
 */
declare class Node extends EventTarget {

  /**
   * The read-only **`baseURI`** property of the Node interface returns the absolute base URL of the document containing the node.
   */
  baseURI: string;

  /**
   * The read-only **`childNodes`** property of the Node interface returns a live NodeList of child nodes of the given element where the first child node is assigned index 0. Child nodes include elements, text and comments.
   */
  childNodes: NodeListOf<ChildNode>;

  /**
   * The read-only **`firstChild`** property of the Node interface returns the node's first child in the tree, or null if the node has no children.
   */
  firstChild: ChildNode | null;

  /**
   * The read-only **`isConnected`** property of the Node interface returns a boolean indicating whether the node is connected (directly or indirectly) to a Document object.
   */
  isConnected: boolean;

  /**
   * The read-only **`lastChild`** property of the Node interface returns the last child of the node, or null if there are no child nodes.
   */
  lastChild: ChildNode | null;

  /**
   * The read-only **`nextSibling`** property of the Node interface returns the node immediately following the specified one in their parent's childNodes, or returns null if the specified node is the last child in the parent element.
   */
  nextSibling: ChildNode | null;

  /**
   * The read-only **`nodeName`** property of Node returns the name of the current node as a string.
   */
  nodeName: string;

  /**
   * The read-only **`nodeType`** property of a Node interface is an integer that identifies what the node is. It distinguishes different kinds of nodes from each other, such as elements, text, and comments.
   */
  nodeType: number;

  /**
   * The **`nodeValue`** property of the Node interface returns or sets the value of the current node.
   */
  nodeValue: string | null;

  /**
   * The read-only **`ownerDocument`** property of the Node interface returns the top-level document object of the node.
   */
  ownerDocument: Document | null;

  /**
   * The read-only **`parentElement`** property of Node interface returns the DOM node's parent Element, or null if the node either has no parent, or its parent isn't a DOM Element. Node.parentNode on the other hand returns any kind of parent, regardless of its type.
   */
  parentElement: HTMLElement | null;

  /**
   * The read-only **`parentNode`** property of the Node interface returns the parent of the specified node in the DOM tree.
   */
  parentNode: ParentNode | null;

  /**
   * The read-only **`previousSibling`** property of the Node interface returns the node immediately preceding the specified one in its parent's childNodes list, or null if the specified node is the first in that list.
   */
  previousSibling: ChildNode | null;

  /**
   * The **`textContent`** property of the Node interface represents the text content of the node and its descendants.
   */
  textContent: string | null;

  /**
   * The **`appendChild()`** method of the Node interface adds a node to the end of the list of children of a specified parent node.
   */
  appendChild(node: T): T;

  /**
   * The **`cloneNode()`** method of the Node interface returns a duplicate of the node on which this method was called. Its parameter controls if the subtree contained in the node is also cloned or not.
   */
  cloneNode(subtree?: boolean): Node;

  /**
   * The **`compareDocumentPosition()`** method of the Node interface reports the position of its argument node relative to the node on which it is called.
   */
  compareDocumentPosition(other: Node): number;

  /**
   * The **`contains()`** method of the Node interface returns a boolean value indicating whether a node is a descendant of a given node, that is the node itself, one of its direct children (childNodes), one of the children's direct children, and so on.
   */
  contains(other: Node | null): boolean;

  /**
   * The **`getRootNode()`** method of the Node interface returns the context object's root, which optionally includes the shadow root if it is available.
   */
  getRootNode(options?: GetRootNodeOptions): Node;

  /**
   * The **`hasChildNodes()`** method of the Node interface returns a boolean value indicating whether the given Node has child nodes or not.
   */
  hasChildNodes(): boolean;

  /**
   * The **`insertBefore()`** method of the Node interface inserts a node before a reference node as a child of a specified parent node.
   */
  insertBefore(node: T, child: Node | null): T;

  /**
   * The **`isDefaultNamespace()`** method of the Node interface accepts a namespace URI as an argument. It returns a boolean value that is true if the namespace is the default namespace on the given node and false if not. The default namespace can be retrieved with Node.lookupNamespaceURI() by passing null as the argument.
   */
  isDefaultNamespace(namespace: string | null): boolean;

  /**
   * The **`isEqualNode()`** method of the Node interface tests whether two nodes are equal. Two nodes are equal when they have the same type, defining characteristics (for elements, this would be their ID, number of children, and so forth), its attributes match, and so on. The specific set of data points that must match varies depending on the types of the nodes.
   */
  isEqualNode(otherNode: Node | null): boolean;

  /**
   * The **`isSameNode()`** method of the Node interface is a legacy alias the for the === strict equality operator. That is, it tests whether two nodes are the same (in other words, whether they reference the same object).
   */
  isSameNode(otherNode: Node | null): boolean;

  /**
   * The **`lookupNamespaceURI()`** method of the Node interface takes a prefix as parameter and returns the namespace URI associated with it on the given node if found (and null if not). This method's existence allows Node objects to be passed as a namespace resolver to XPathEvaluator.createExpression() and XPathEvaluator.evaluate().
   */
  lookupNamespaceURI(prefix: string | null): string | null;

  /**
   * The **`lookupPrefix()`** method of the Node interface returns a string containing the prefix for a given namespace URI, if present, and null if not. When multiple prefixes are possible, the first prefix is returned.
   */
  lookupPrefix(namespace: string | null): string | null;

  /**
   * The **`normalize()`** method of the Node interface puts the specified node and all of its sub-tree into a normalized form. In a normalized sub-tree, no text nodes in the sub-tree are empty and there are no adjacent text nodes.
   */
  normalize(): void;

  /**
   * The **`removeChild()`** method of the Node interface removes a child node from the DOM and returns the removed node.
   */
  removeChild(child: T): T;

  /**
   * The **`replaceChild()`** method of the Node interface replaces a child node within the given (parent) node.
   */
  replaceChild(node: Node, child: T): T;

  /**
   * node is an element.
   */
  ELEMENT_NODE: 1;

  /**
   * Named value for node on `Node`. Compare against `Node.ATTRIBUTE_NODE` to avoid depending on the numeric code.
   */
  ATTRIBUTE_NODE: 2;

  /**
   * node is a Text node.
   */
  TEXT_NODE: 3;

  /**
   * node is a CDATASection node.
   */
  CDATA_SECTION_NODE: 4;

  /**
   * Named value for reference node on `Node`. Compare against `Node.ENTITY_REFERENCE_NODE` to avoid depending on the numeric code.
   */
  ENTITY_REFERENCE_NODE: 5;

  /**
   * Named value for node on `Node`. Compare against `Node.ENTITY_NODE` to avoid depending on the numeric code.
   */
  ENTITY_NODE: 6;

  /**
   * node is a ProcessingInstruction node.
   */
  PROCESSING_INSTRUCTION_NODE: 7;

  /**
   * node is a Comment node.
   */
  COMMENT_NODE: 8;

  /**
   * node is a document.
   */
  DOCUMENT_NODE: 9;

  /**
   * node is a doctype.
   */
  DOCUMENT_TYPE_NODE: 10;

  /**
   * node is a DocumentFragment node.
   */
  DOCUMENT_FRAGMENT_NODE: 11;

  /**
   * Named value for node on `Node`. Compare against `Node.NOTATION_NODE` to avoid depending on the numeric code.
   */
  NOTATION_NODE: 12;

  /**
   * Set when node and other are not in the same tree.
   */
  DOCUMENT_POSITION_DISCONNECTED: 0x01;

  /**
   * Set when other is preceding node.
   */
  DOCUMENT_POSITION_PRECEDING: 0x02;

  /**
   * Set when other is following node.
   */
  DOCUMENT_POSITION_FOLLOWING: 0x04;

  /**
   * Set when other is an ancestor of node.
   */
  DOCUMENT_POSITION_CONTAINS: 0x08;

  /**
   * Set when other is a descendant of node.
   */
  DOCUMENT_POSITION_CONTAINED_BY: 0x10;

  /**
   * Named value for position implementation specific on `Node`. Compare against `Node.DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC` to avoid depending on the numeric code.
   */
  DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC: 0x20;

  /**
   * Prototype shared by instances of `Node`. Use it to inspect the instance API.
   */
  static prototype: Node;

  /**
   * Construct an instance with `new Node()`.
   *
   * The DOM **`Node`** interface is an abstract base class upon which many other DOM API objects are based, thus letting those object types be used similarly and often interchangeably. As an abstract class, there is no such thing as a plain Node object. All objects that implement Node functionality are based on one of its subclasses. Most notable are Document, Element, and DocumentFragment.
   */
  constructor();

  /**
   * node is an element.
   */
  static ELEMENT_NODE: 1;

  /**
   * Named value for node on `Node`. Compare against `Node.ATTRIBUTE_NODE` to avoid depending on the numeric code.
   */
  static ATTRIBUTE_NODE: 2;

  /**
   * node is a Text node.
   */
  static TEXT_NODE: 3;

  /**
   * node is a CDATASection node.
   */
  static CDATA_SECTION_NODE: 4;

  /**
   * Named value for reference node on `Node`. Compare against `Node.ENTITY_REFERENCE_NODE` to avoid depending on the numeric code.
   */
  static ENTITY_REFERENCE_NODE: 5;

  /**
   * Named value for node on `Node`. Compare against `Node.ENTITY_NODE` to avoid depending on the numeric code.
   */
  static ENTITY_NODE: 6;

  /**
   * node is a ProcessingInstruction node.
   */
  static PROCESSING_INSTRUCTION_NODE: 7;

  /**
   * node is a Comment node.
   */
  static COMMENT_NODE: 8;

  /**
   * node is a document.
   */
  static DOCUMENT_NODE: 9;

  /**
   * node is a doctype.
   */
  static DOCUMENT_TYPE_NODE: 10;

  /**
   * node is a DocumentFragment node.
   */
  static DOCUMENT_FRAGMENT_NODE: 11;

  /**
   * Named value for node on `Node`. Compare against `Node.NOTATION_NODE` to avoid depending on the numeric code.
   */
  static NOTATION_NODE: 12;

  /**
   * Set when node and other are not in the same tree.
   */
  static DOCUMENT_POSITION_DISCONNECTED: 0x01;

  /**
   * Set when other is preceding node.
   */
  static DOCUMENT_POSITION_PRECEDING: 0x02;

  /**
   * Set when other is following node.
   */
  static DOCUMENT_POSITION_FOLLOWING: 0x04;

  /**
   * Set when other is an ancestor of node.
   */
  static DOCUMENT_POSITION_CONTAINS: 0x08;

  /**
   * Set when other is a descendant of node.
   */
  static DOCUMENT_POSITION_CONTAINED_BY: 0x10;

  /**
   * Named value for position implementation specific on `Node`. Compare against `Node.DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC` to avoid depending on the numeric code.
   */
  static DOCUMENT_POSITION_IMPLEMENTATION_SPECIFIC: 0x20;
}
