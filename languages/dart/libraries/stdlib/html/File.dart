import 'dart:html';

/// Use `File` from `dart:html` as a class type.
class File extends Blob {

  /// Declared by `dart:html`. Use `File(List<Object> fileBits, String fileName, [ Map? options ]);` on `File`.
  File(List<Object> fileBits, String fileName, [ Map? options ]);

  /// Declared by `dart:html`. Use `int? lastModified;` on `File`.
  int? lastModified;

  /// Declared by `dart:html`. Use `DateTime lastModifiedDate;` on `File`.
  DateTime lastModifiedDate;

  /// Declared by `dart:html`. Use `String name;` on `File`.
  String name;

  /// Declared by `dart:html`. Use `String? relativePath;` on `File`.
  String? relativePath;

}
