import 'dart:html';

/// Use `DocumentOrShadowRoot` from `dart:html` as a class type.
class DocumentOrShadowRoot {

  /// Declared by `dart:html`. Use `Element? activeElement;` on `DocumentOrShadowRoot`.
  Element? activeElement;

  /// Declared by `dart:html`. Use `Element? elementFromPoint(int x, int y);` on `DocumentOrShadowRoot`.
  Element? elementFromPoint(int x, int y);

  /// Declared by `dart:html`. Use `List<Element> elementsFromPoint(int x, int y);` on `DocumentOrShadowRoot`.
  List<Element> elementsFromPoint(int x, int y);

  /// Declared by `dart:html`. Use `Element? fullscreenElement;` on `DocumentOrShadowRoot`.
  Element? fullscreenElement;

  /// Declared by `dart:html`. Use `Selection? getSelection();` on `DocumentOrShadowRoot`.
  Selection? getSelection();

  /// Declared by `dart:html`. Use `Element? pointerLockElement;` on `DocumentOrShadowRoot`.
  Element? pointerLockElement;

  /// Declared by `dart:html`. Use `List<StyleSheet>? styleSheets;` on `DocumentOrShadowRoot`.
  List<StyleSheet>? styleSheets;

}
