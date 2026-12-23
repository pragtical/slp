import 'dart:html';

/// Use `NodeIterator` from `dart:html` as a class type.
class NodeIterator {

  /// Declared by `dart:html`. Use `NodeIterator(Node root, int whatToShow);` on `NodeIterator`.
  NodeIterator(Node root, int whatToShow);

  /// Declared by `dart:html`. Use `void detach();` on `NodeIterator`.
  void detach();

  /// Declared by `dart:html`. Use `Node? nextNode();` on `NodeIterator`.
  Node? nextNode();

  /// Declared by `dart:html`. Use `bool? pointerBeforeReferenceNode;` on `NodeIterator`.
  bool? pointerBeforeReferenceNode;

  /// Declared by `dart:html`. Use `Node? previousNode();` on `NodeIterator`.
  Node? previousNode();

  /// Declared by `dart:html`. Use `Node? referenceNode;` on `NodeIterator`.
  Node? referenceNode;

  /// Declared by `dart:html`. Use `Node root;` on `NodeIterator`.
  Node root;

  /// Declared by `dart:html`. Use `int whatToShow;` on `NodeIterator`.
  int whatToShow;

}
