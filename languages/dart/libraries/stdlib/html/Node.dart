import 'dart:html';

/// Use `Node` from `dart:html` as a class type.
class Node extends EventTarget {

  /// Declared by `dart:html`. Use `static const int ATTRIBUTE_NODE;` on `Node`.
  static const int ATTRIBUTE_NODE;

  /// Declared by `dart:html`. Use `static const int CDATA_SECTION_NODE;` on `Node`.
  static const int CDATA_SECTION_NODE;

  /// Declared by `dart:html`. Use `static const int COMMENT_NODE;` on `Node`.
  static const int COMMENT_NODE;

  /// Declared by `dart:html`. Use `static const int DOCUMENT_FRAGMENT_NODE;` on `Node`.
  static const int DOCUMENT_FRAGMENT_NODE;

  /// Declared by `dart:html`. Use `static const int DOCUMENT_NODE;` on `Node`.
  static const int DOCUMENT_NODE;

  /// Declared by `dart:html`. Use `static const int DOCUMENT_TYPE_NODE;` on `Node`.
  static const int DOCUMENT_TYPE_NODE;

  /// Declared by `dart:html`. Use `static const int ELEMENT_NODE;` on `Node`.
  static const int ELEMENT_NODE;

  /// Declared by `dart:html`. Use `static const int ENTITY_NODE;` on `Node`.
  static const int ENTITY_NODE;

  /// Declared by `dart:html`. Use `static const int ENTITY_REFERENCE_NODE;` on `Node`.
  static const int ENTITY_REFERENCE_NODE;

  /// Declared by `dart:html`. Use `static const int NOTATION_NODE;` on `Node`.
  static const int NOTATION_NODE;

  /// Declared by `dart:html`. Use `static const int PROCESSING_INSTRUCTION_NODE;` on `Node`.
  static const int PROCESSING_INSTRUCTION_NODE;

  /// Declared by `dart:html`. Use `static const int TEXT_NODE;` on `Node`.
  static const int TEXT_NODE;

  /// Adds a node to the end of the child nodes list of this node.
  ///
  /// If the node already exists in this document, it will be removed from its current parent node, then added to this node.
  Node append(Node node);

  /// Declared by `dart:html`. Use `String? baseUri;` on `Node`.
  String? baseUri;

  /// A list of this node's children.
  List<Node> childNodes;

  /// Returns a copy of this node.
  ///
  /// If `deep` is `true`, then all of this node's children and descendants are copied as well. If `deep` is `false`, then only this node is copied.
  Node clone(bool? deep);

  /// Returns true if this node contains the specified node.
  bool contains(Node? other);

  /// The first child of this node.
  Node? firstChild;

  /// Declared by `dart:html`. Use `Node getRootNode([ Map? options ]);` on `Node`.
  Node getRootNode([ Map? options ]);

  /// Returns true if this node has any children.
  bool hasChildNodes();

  /// Inserts all of the nodes into this node directly before child.
  ///
  /// See also:
  void insertAllBefore(Iterable<Node> newNodes, Node child);

  /// Inserts the given node into this node directly before child. If child is `null`, then the given node is inserted at the end of this node's child nodes.
  Node insertBefore(Node node, Node? child);

  /// Declared by `dart:html`. Use `bool? isConnected;` on `Node`.
  bool? isConnected;

  /// The last child of this node.
  Node? lastChild;

  /// The next sibling node.
  Node? nextNode;

  /// The name of this node.
  ///
  /// This varies by this node's nodeType.
  String? nodeName;

  /// The type of node.
  ///
  /// This value is one of:
  int nodeType;

  /// The value of this node.
  ///
  /// This varies by this type's nodeType.
  String? nodeValue;

  /// A modifiable list of this node's children.
  List<Node> nodes;

  /// The document this node belongs to.
  ///
  /// Returns null if this node does not belong to any document.
  Document? ownerDocument;

  /// The parent element of this node.
  ///
  /// Returns null if this node either does not have a parent or its parent is not an element.
  Element? parent;

  /// The parent node of this node.
  Node? parentNode;

  /// The previous sibling node.
  Node? previousNode;

  /// Removes this node from the DOM.
  void remove();

  /// Replaces this node with another node.
  Node replaceWith(Node otherNode);

  /// All text within this node and its descendants.
  String? text;

  /// Print out a String representation of this Node.
  String toString();

}
