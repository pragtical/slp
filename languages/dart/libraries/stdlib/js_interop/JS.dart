import 'dart:js_interop';

/// An annotation on a JavaScript interop declaration.
///
/// This annotation defines a given library, top-level external declaration, or extension type as a JavaScript interop declaration.
class JS {

  /// Declared by `dart:js_interop`. Use `JS([ String? name ]);` on `JS`.
  JS([ String? name ]);

  /// Declared by `dart:js_interop`. Use `String? name;` on `JS`.
  String? name;

}
