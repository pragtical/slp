import 'dart:html';

/// Use `CustomElementRegistry` from `dart:html` as a class type.
class CustomElementRegistry {

  /// Declared by `dart:html`. Use `void define(String name, Object constructor, [ Map? options ]);` on `CustomElementRegistry`.
  void define(String name, Object constructor, [ Map? options ]);

  /// Declared by `dart:html`. Use `Object? get(String name);` on `CustomElementRegistry`.
  Object? get(String name);

  /// Declared by `dart:html`. Use `Future whenDefined(String name);` on `CustomElementRegistry`.
  Future whenDefined(String name);

}
