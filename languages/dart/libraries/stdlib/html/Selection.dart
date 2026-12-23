import 'dart:html';

/// Use `Selection` from `dart:html` as a class type.
class Selection {

  /// Declared by `dart:html`. Use `void addRange(Range range);` on `Selection`.
  void addRange(Range range);

  /// Declared by `dart:html`. Use `Node? anchorNode;` on `Selection`.
  Node? anchorNode;

  /// Declared by `dart:html`. Use `int? anchorOffset;` on `Selection`.
  int? anchorOffset;

  /// Declared by `dart:html`. Use `Node? baseNode;` on `Selection`.
  Node? baseNode;

  /// Declared by `dart:html`. Use `int? baseOffset;` on `Selection`.
  int? baseOffset;

  /// Declared by `dart:html`. Use `void collapse(Node? node, [ int? offset ]);` on `Selection`.
  void collapse(Node? node, [ int? offset ]);

  /// Declared by `dart:html`. Use `void collapseToEnd();` on `Selection`.
  void collapseToEnd();

  /// Declared by `dart:html`. Use `void collapseToStart();` on `Selection`.
  void collapseToStart();

  /// Declared by `dart:html`. Use `bool containsNode(Node node, [ bool? allowPartialContainment ]);` on `Selection`.
  bool containsNode(Node node, [ bool? allowPartialContainment ]);

  /// Declared by `dart:html`. Use `void deleteFromDocument();` on `Selection`.
  void deleteFromDocument();

  /// Declared by `dart:html`. Use `void empty();` on `Selection`.
  void empty();

  /// Declared by `dart:html`. Use `void extend(Node node, [ int? offset ]);` on `Selection`.
  void extend(Node node, [ int? offset ]);

  /// Declared by `dart:html`. Use `Node? extentNode;` on `Selection`.
  Node? extentNode;

  /// Declared by `dart:html`. Use `int? extentOffset;` on `Selection`.
  int? extentOffset;

  /// Declared by `dart:html`. Use `Node? focusNode;` on `Selection`.
  Node? focusNode;

  /// Declared by `dart:html`. Use `int? focusOffset;` on `Selection`.
  int? focusOffset;

  /// Declared by `dart:html`. Use `Range getRangeAt(int index);` on `Selection`.
  Range getRangeAt(int index);

  /// Declared by `dart:html`. Use `bool? isCollapsed;` on `Selection`.
  bool? isCollapsed;

  /// Declared by `dart:html`. Use `void modify(String? alter, String? direction, String? granularity);` on `Selection`.
  void modify(String? alter, String? direction, String? granularity);

  /// Declared by `dart:html`. Use `int? rangeCount;` on `Selection`.
  int? rangeCount;

  /// Declared by `dart:html`. Use `void removeAllRanges();` on `Selection`.
  void removeAllRanges();

  /// Declared by `dart:html`. Use `void removeRange(Range range);` on `Selection`.
  void removeRange(Range range);

  /// Declared by `dart:html`. Use `void selectAllChildren(Node node);` on `Selection`.
  void selectAllChildren(Node node);

  /// Declared by `dart:html`. Use `void setBaseAndExtent(Node? baseNode, int baseOffset, Node? extentNode, int extentOffset,);` on `Selection`.
  void setBaseAndExtent(Node? baseNode, int baseOffset, Node? extentNode, int extentOffset,);

  /// Declared by `dart:html`. Use `void setPosition(Node? node, [ int? offset ]);` on `Selection`.
  void setPosition(Node? node, [ int? offset ]);

  /// Declared by `dart:html`. Use `String? type;` on `Selection`.
  String? type;

}
