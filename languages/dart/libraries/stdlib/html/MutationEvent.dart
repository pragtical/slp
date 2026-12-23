import 'dart:html';

/// Use `MutationEvent` from `dart:html` as a class type.
class MutationEvent extends Event {

  /// Declared by `dart:html`. Use `static const int ADDITION;` on `MutationEvent`.
  static const int ADDITION;

  /// Declared by `dart:html`. Use `static const int MODIFICATION;` on `MutationEvent`.
  static const int MODIFICATION;

  /// Declared by `dart:html`. Use `static const int REMOVAL;` on `MutationEvent`.
  static const int REMOVAL;

  /// Declared by `dart:html`. Use `int? attrChange;` on `MutationEvent`.
  int? attrChange;

  /// Declared by `dart:html`. Use `String? attrName;` on `MutationEvent`.
  String? attrName;

  /// Declared by `dart:html`. Use `void initMutationEvent(String? type, bool? bubbles, bool? cancelable, Node? relatedNode, String? prevValue, String? newValue, String? attrName, int? attrChange,);` on `MutationEvent`.
  void initMutationEvent(String? type, bool? bubbles, bool? cancelable, Node? relatedNode, String? prevValue, String? newValue, String? attrName, int? attrChange,);

  /// Declared by `dart:html`. Use `String? newValue;` on `MutationEvent`.
  String? newValue;

  /// Declared by `dart:html`. Use `String? prevValue;` on `MutationEvent`.
  String? prevValue;

  /// Declared by `dart:html`. Use `Node? relatedNode;` on `MutationEvent`.
  Node? relatedNode;

}
