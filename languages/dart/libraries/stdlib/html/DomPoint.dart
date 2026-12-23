import 'dart:html';

/// Use `DomPoint` from `dart:html` as a class type.
class DomPoint extends DomPointReadOnly {

  /// Declared by `dart:html`. Use `DomPoint([ num? x, num? y, num? z, num? w, ]);` on `DomPoint`.
  DomPoint([ num? x, num? y, num? z, num? w, ]);

  /// Declared by `dart:html`. Use `static DomPoint fromPoint([ Map? other ]);` on `DomPoint`.
  static DomPoint fromPoint([ Map? other ]);

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `num? w;` on `DomPoint`.
  num? w;

  /// Declared by `dart:html`. Use `num? x;` on `DomPoint`.
  num? x;

  /// Declared by `dart:html`. Use `num? y;` on `DomPoint`.
  num? y;

  /// Declared by `dart:html`. Use `num? z;` on `DomPoint`.
  num? z;

}
