import 'dart:html';

/// Use `Blob` from `dart:html` as a class type.
class Blob {

  /// Declared by `dart:html`. Use `Blob(List blobParts, [ String? type, String? endings ]);` on `Blob`.
  Blob(List blobParts, [ String? type, String? endings ]);

  /// Declared by `dart:html`. Use `int size;` on `Blob`.
  int size;

  /// Declared by `dart:html`. Use `Blob slice([ int? start, int? end, String? contentType ]);` on `Blob`.
  Blob slice([ int? start, int? end, String? contentType ]);

  /// Declared by `dart:html`. Use `String type;` on `Blob`.
  String type;

}
