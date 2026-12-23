import 'dart:html';

/// Use `TreeWalker` from `dart:html` as a class type.
class TreeWalker {

  /// Declared by `dart:html`. Use `TreeWalker(Node root, int whatToShow);` on `TreeWalker`.
  TreeWalker(Node root, int whatToShow);

  /// Declared by `dart:html`. Use `Node currentNode;` on `TreeWalker`.
  Node currentNode;

  /// Declared by `dart:html`. Use `NodeFilter? filter;` on `TreeWalker`.
  NodeFilter? filter;

  /// Declared by `dart:html`. Use `Node? firstChild();` on `TreeWalker`.
  Node? firstChild();

  /// Declared by `dart:html`. Use `Node? lastChild();` on `TreeWalker`.
  Node? lastChild();

  /// Declared by `dart:html`. Use `Node? nextNode();` on `TreeWalker`.
  Node? nextNode();

  /// Declared by `dart:html`. Use `Node? nextSibling();` on `TreeWalker`.
  Node? nextSibling();

  /// Declared by `dart:html`. Use `Node? parentNode();` on `TreeWalker`.
  Node? parentNode();

  /// Declared by `dart:html`. Use `Node? previousNode();` on `TreeWalker`.
  Node? previousNode();

  /// Declared by `dart:html`. Use `Node? previousSibling();` on `TreeWalker`.
  Node? previousSibling();

  /// Declared by `dart:html`. Use `Node root;` on `TreeWalker`.
  Node root;

  /// Declared by `dart:html`. Use `int whatToShow;` on `TreeWalker`.
  int whatToShow;

}
