import 'dart:html';

/// Use `Range` from `dart:html` as a class type.
class Range {

  /// Declared by `dart:html`. Use `static const int END_TO_END;` on `Range`.
  static const int END_TO_END;

  /// Declared by `dart:html`. Use `static const int END_TO_START;` on `Range`.
  static const int END_TO_START;

  /// Declared by `dart:html`. Use `Range.fromPoint(Point<num> point);` on `Range`.
  Range.fromPoint(Point<num> point);

  /// Declared by `dart:html`. Use `Range();` on `Range`.
  Range();

  /// Declared by `dart:html`. Use `static const int START_TO_END;` on `Range`.
  static const int START_TO_END;

  /// Declared by `dart:html`. Use `static const int START_TO_START;` on `Range`.
  static const int START_TO_START;

  /// Declared by `dart:html`. Use `DocumentFragment cloneContents();` on `Range`.
  DocumentFragment cloneContents();

  /// Declared by `dart:html`. Use `Range cloneRange();` on `Range`.
  Range cloneRange();

  /// Declared by `dart:html`. Use `void collapse([ bool? toStart ]);` on `Range`.
  void collapse([ bool? toStart ]);

  /// Declared by `dart:html`. Use `bool collapsed;` on `Range`.
  bool collapsed;

  /// Declared by `dart:html`. Use `Node commonAncestorContainer;` on `Range`.
  Node commonAncestorContainer;

  /// Declared by `dart:html`. Use `int compareBoundaryPoints(int how, Range sourceRange);` on `Range`.
  int compareBoundaryPoints(int how, Range sourceRange);

  /// Declared by `dart:html`. Use `int comparePoint(Node node, int offset);` on `Range`.
  int comparePoint(Node node, int offset);

  /// Declared by `dart:html`. Use `DocumentFragment createContextualFragment(String fragment);` on `Range`.
  DocumentFragment createContextualFragment(String fragment);

  /// Declared by `dart:html`. Use `void deleteContents();` on `Range`.
  void deleteContents();

  /// Declared by `dart:html`. Use `void detach();` on `Range`.
  void detach();

  /// Declared by `dart:html`. Use `Node endContainer;` on `Range`.
  Node endContainer;

  /// Declared by `dart:html`. Use `int endOffset;` on `Range`.
  int endOffset;

  /// Declared by `dart:html`. Use `void expand(String? unit);` on `Range`.
  void expand(String? unit);

  /// Declared by `dart:html`. Use `DocumentFragment extractContents();` on `Range`.
  DocumentFragment extractContents();

  /// Declared by `dart:html`. Use `Rectangle<num> getBoundingClientRect();` on `Range`.
  Rectangle<num> getBoundingClientRect();

  /// Declared by `dart:html`. Use `List<Rectangle<num>> getClientRects();` on `Range`.
  List<Rectangle<num>> getClientRects();

  /// Declared by `dart:html`. Use `void insertNode(Node node);` on `Range`.
  void insertNode(Node node);

  /// Declared by `dart:html`. Use `bool isPointInRange(Node node, int offset);` on `Range`.
  bool isPointInRange(Node node, int offset);

  /// Declared by `dart:html`. Use `void selectNode(Node node);` on `Range`.
  void selectNode(Node node);

  /// Declared by `dart:html`. Use `void selectNodeContents(Node node);` on `Range`.
  void selectNodeContents(Node node);

  /// Declared by `dart:html`. Use `void setEnd(Node node, int offset);` on `Range`.
  void setEnd(Node node, int offset);

  /// Declared by `dart:html`. Use `void setEndAfter(Node node);` on `Range`.
  void setEndAfter(Node node);

  /// Declared by `dart:html`. Use `void setEndBefore(Node node);` on `Range`.
  void setEndBefore(Node node);

  /// Declared by `dart:html`. Use `void setStart(Node node, int offset);` on `Range`.
  void setStart(Node node, int offset);

  /// Declared by `dart:html`. Use `void setStartAfter(Node node);` on `Range`.
  void setStartAfter(Node node);

  /// Declared by `dart:html`. Use `void setStartBefore(Node node);` on `Range`.
  void setStartBefore(Node node);

  /// Declared by `dart:html`. Use `Node startContainer;` on `Range`.
  Node startContainer;

  /// Declared by `dart:html`. Use `int startOffset;` on `Range`.
  int startOffset;

  /// Checks if createContextualFragment is supported.
  ///
  /// See also:
  bool supportsCreateContextualFragment;

  /// Declared by `dart:html`. Use `void surroundContents(Node newParent);` on `Range`.
  void surroundContents(Node newParent);

}
