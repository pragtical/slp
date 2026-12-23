import 'dart:html';

/// Use `CssTransformValue` from `dart:html` as a class type.
class CssTransformValue extends CssStyleValue {

  /// Declared by `dart:html`. Use `CssTransformValue([ List<CssTransformComponent>? transformComponents ]);` on `CssTransformValue`.
  CssTransformValue([ List<CssTransformComponent>? transformComponents ]);

  /// Declared by `dart:html`. Use `CssTransformComponent componentAtIndex(int index);` on `CssTransformValue`.
  CssTransformComponent componentAtIndex(int index);

  /// Declared by `dart:html`. Use `bool? is2D;` on `CssTransformValue`.
  bool? is2D;

  /// Declared by `dart:html`. Use `int? length;` on `CssTransformValue`.
  int? length;

  /// Declared by `dart:html`. Use `DomMatrix toMatrix();` on `CssTransformValue`.
  DomMatrix toMatrix();

}
