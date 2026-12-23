import 'dart:html';

/// Use `ShadowRoot` from `dart:html` as a class type.
class ShadowRoot extends DocumentFragment implements DocumentOrShadowRoot {

  /// Declared by `dart:html`. Use `Element? activeElement;` on `ShadowRoot`.
  Element? activeElement;

  /// Declared by `dart:html`. Use `bool applyAuthorStyles;` on `ShadowRoot`.
  bool applyAuthorStyles;

  /// Declared by `dart:html`. Use `bool? delegatesFocus;` on `ShadowRoot`.
  bool? delegatesFocus;

  /// Declared by `dart:html`. Use `Element? elementFromPoint(int x, int y);` on `ShadowRoot`.
  Element? elementFromPoint(int x, int y);

  /// Declared by `dart:html`. Use `List<Element> elementsFromPoint(int x, int y);` on `ShadowRoot`.
  List<Element> elementsFromPoint(int x, int y);

  /// Declared by `dart:html`. Use `Element? fullscreenElement;` on `ShadowRoot`.
  Element? fullscreenElement;

  /// Declared by `dart:html`. Use `Selection? getSelection();` on `ShadowRoot`.
  Selection? getSelection();

  /// Declared by `dart:html`. Use `Element? host;` on `ShadowRoot`.
  Element? host;

  /// Declared by `dart:html`. Use `String? innerHtml;` on `ShadowRoot`.
  String? innerHtml;

  /// Declared by `dart:html`. Use `String? mode;` on `ShadowRoot`.
  String? mode;

  /// Declared by `dart:html`. Use `ShadowRoot? olderShadowRoot;` on `ShadowRoot`.
  ShadowRoot? olderShadowRoot;

  /// Declared by `dart:html`. Use `Element? pointerLockElement;` on `ShadowRoot`.
  Element? pointerLockElement;

  /// Declared by `dart:html`. Use `bool resetStyleInheritance;` on `ShadowRoot`.
  bool resetStyleInheritance;

  /// Declared by `dart:html`. Use `List<StyleSheet>? styleSheets;` on `ShadowRoot`.
  List<StyleSheet>? styleSheets;

  /// Declared by `dart:html`. Use `bool supported;` on `ShadowRoot`.
  bool supported;

}
