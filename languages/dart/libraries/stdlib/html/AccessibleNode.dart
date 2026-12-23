import 'dart:html';

/// Use `AccessibleNode` from `dart:html` as a class type.
class AccessibleNode extends EventTarget {

  /// Declared by `dart:html`. Use `AccessibleNode();` on `AccessibleNode`.
  AccessibleNode();

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> accessibleClickEvent;` on `AccessibleNode`.
  static const EventStreamProvider<Event> accessibleClickEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> accessibleContextMenuEvent;` on `AccessibleNode`.
  static const EventStreamProvider<Event> accessibleContextMenuEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> accessibleDecrementEvent;` on `AccessibleNode`.
  static const EventStreamProvider<Event> accessibleDecrementEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> accessibleFocusEvent;` on `AccessibleNode`.
  static const EventStreamProvider<Event> accessibleFocusEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> accessibleIncrementEvent;` on `AccessibleNode`.
  static const EventStreamProvider<Event> accessibleIncrementEvent;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> accessibleScrollIntoViewEvent;` on `AccessibleNode`.
  static const EventStreamProvider<Event> accessibleScrollIntoViewEvent;

  /// Declared by `dart:html`. Use `AccessibleNode? activeDescendant;` on `AccessibleNode`.
  AccessibleNode? activeDescendant;

  /// Declared by `dart:html`. Use `void appendChild(AccessibleNode child);` on `AccessibleNode`.
  void appendChild(AccessibleNode child);

  /// Declared by `dart:html`. Use `bool? atomic;` on `AccessibleNode`.
  bool? atomic;

  /// Declared by `dart:html`. Use `String? autocomplete;` on `AccessibleNode`.
  String? autocomplete;

  /// Declared by `dart:html`. Use `bool? busy;` on `AccessibleNode`.
  bool? busy;

  /// Declared by `dart:html`. Use `String? checked;` on `AccessibleNode`.
  String? checked;

  /// Declared by `dart:html`. Use `int? colCount;` on `AccessibleNode`.
  int? colCount;

  /// Declared by `dart:html`. Use `int? colIndex;` on `AccessibleNode`.
  int? colIndex;

  /// Declared by `dart:html`. Use `int? colSpan;` on `AccessibleNode`.
  int? colSpan;

  /// Declared by `dart:html`. Use `AccessibleNodeList? controls;` on `AccessibleNode`.
  AccessibleNodeList? controls;

  /// Declared by `dart:html`. Use `String? current;` on `AccessibleNode`.
  String? current;

  /// Declared by `dart:html`. Use `AccessibleNodeList? describedBy;` on `AccessibleNode`.
  AccessibleNodeList? describedBy;

  /// Declared by `dart:html`. Use `AccessibleNode? details;` on `AccessibleNode`.
  AccessibleNode? details;

  /// Declared by `dart:html`. Use `bool? disabled;` on `AccessibleNode`.
  bool? disabled;

  /// Declared by `dart:html`. Use `AccessibleNode? errorMessage;` on `AccessibleNode`.
  AccessibleNode? errorMessage;

  /// Declared by `dart:html`. Use `bool? expanded;` on `AccessibleNode`.
  bool? expanded;

  /// Declared by `dart:html`. Use `AccessibleNodeList? flowTo;` on `AccessibleNode`.
  AccessibleNodeList? flowTo;

  /// Declared by `dart:html`. Use `String? hasPopUp;` on `AccessibleNode`.
  String? hasPopUp;

  /// Declared by `dart:html`. Use `bool? hidden;` on `AccessibleNode`.
  bool? hidden;

  /// Declared by `dart:html`. Use `String? invalid;` on `AccessibleNode`.
  String? invalid;

  /// Declared by `dart:html`. Use `String? keyShortcuts;` on `AccessibleNode`.
  String? keyShortcuts;

  /// Declared by `dart:html`. Use `String? label;` on `AccessibleNode`.
  String? label;

  /// Declared by `dart:html`. Use `AccessibleNodeList? labeledBy;` on `AccessibleNode`.
  AccessibleNodeList? labeledBy;

  /// Declared by `dart:html`. Use `int? level;` on `AccessibleNode`.
  int? level;

  /// Declared by `dart:html`. Use `String? live;` on `AccessibleNode`.
  String? live;

  /// Declared by `dart:html`. Use `bool? modal;` on `AccessibleNode`.
  bool? modal;

  /// Declared by `dart:html`. Use `bool? multiline;` on `AccessibleNode`.
  bool? multiline;

  /// Declared by `dart:html`. Use `bool? multiselectable;` on `AccessibleNode`.
  bool? multiselectable;

  /// Declared by `dart:html`. Use `Stream<Event> onAccessibleClick;` on `AccessibleNode`.
  Stream<Event> onAccessibleClick;

  /// Declared by `dart:html`. Use `Stream<Event> onAccessibleContextMenu;` on `AccessibleNode`.
  Stream<Event> onAccessibleContextMenu;

  /// Declared by `dart:html`. Use `Stream<Event> onAccessibleDecrement;` on `AccessibleNode`.
  Stream<Event> onAccessibleDecrement;

  /// Declared by `dart:html`. Use `Stream<Event> onAccessibleFocus;` on `AccessibleNode`.
  Stream<Event> onAccessibleFocus;

  /// Declared by `dart:html`. Use `Stream<Event> onAccessibleIncrement;` on `AccessibleNode`.
  Stream<Event> onAccessibleIncrement;

  /// Declared by `dart:html`. Use `Stream<Event> onAccessibleScrollIntoView;` on `AccessibleNode`.
  Stream<Event> onAccessibleScrollIntoView;

  /// Declared by `dart:html`. Use `String? orientation;` on `AccessibleNode`.
  String? orientation;

  /// Declared by `dart:html`. Use `AccessibleNodeList? owns;` on `AccessibleNode`.
  AccessibleNodeList? owns;

  /// Declared by `dart:html`. Use `String? placeholder;` on `AccessibleNode`.
  String? placeholder;

  /// Declared by `dart:html`. Use `int? posInSet;` on `AccessibleNode`.
  int? posInSet;

  /// Declared by `dart:html`. Use `String? pressed;` on `AccessibleNode`.
  String? pressed;

  /// Declared by `dart:html`. Use `bool? readOnly;` on `AccessibleNode`.
  bool? readOnly;

  /// Declared by `dart:html`. Use `String? relevant;` on `AccessibleNode`.
  String? relevant;

  /// Declared by `dart:html`. Use `bool? required;` on `AccessibleNode`.
  bool? required;

  /// Declared by `dart:html`. Use `String? role;` on `AccessibleNode`.
  String? role;

  /// Declared by `dart:html`. Use `String? roleDescription;` on `AccessibleNode`.
  String? roleDescription;

  /// Declared by `dart:html`. Use `int? rowCount;` on `AccessibleNode`.
  int? rowCount;

  /// Declared by `dart:html`. Use `int? rowIndex;` on `AccessibleNode`.
  int? rowIndex;

  /// Declared by `dart:html`. Use `int? rowSpan;` on `AccessibleNode`.
  int? rowSpan;

  /// Declared by `dart:html`. Use `bool? selected;` on `AccessibleNode`.
  bool? selected;

  /// Declared by `dart:html`. Use `int? setSize;` on `AccessibleNode`.
  int? setSize;

  /// Declared by `dart:html`. Use `String? sort;` on `AccessibleNode`.
  String? sort;

  /// Declared by `dart:html`. Use `num? valueMax;` on `AccessibleNode`.
  num? valueMax;

  /// Declared by `dart:html`. Use `num? valueMin;` on `AccessibleNode`.
  num? valueMin;

  /// Declared by `dart:html`. Use `num? valueNow;` on `AccessibleNode`.
  num? valueNow;

  /// Declared by `dart:html`. Use `String? valueText;` on `AccessibleNode`.
  String? valueText;

}
