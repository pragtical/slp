import 'dart:html';

/// Use `FormData` from `dart:html` as a class type.
class FormData {

  /// Declared by `dart:html`. Use `FormData([ FormElement? form ]);` on `FormData`.
  FormData([ FormElement? form ]);

  /// Declared by `dart:html`. Use `void append(String name, String value);` on `FormData`.
  void append(String name, String value);

  /// Declared by `dart:html`. Use `void appendBlob(String name, Blob value, [ String? filename ]);` on `FormData`.
  void appendBlob(String name, Blob value, [ String? filename ]);

  /// Declared by `dart:html`. Use `void delete(String name);` on `FormData`.
  void delete(String name);

  /// Declared by `dart:html`. Use `Object? get(String name);` on `FormData`.
  Object? get(String name);

  /// Declared by `dart:html`. Use `List<Object> getAll(String name);` on `FormData`.
  List<Object> getAll(String name);

  /// Declared by `dart:html`. Use `bool has(String name);` on `FormData`.
  bool has(String name);

  /// Declared by `dart:html`. Use `void set(String name, dynamic value, [ String? filename ]);` on `FormData`.
  void set(String name, dynamic value, [ String? filename ]);

  /// Checks if this type is supported on the current platform.
  bool supported;

}
