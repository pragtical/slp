import 'dart:html';

/// Use `CloseEvent` from `dart:html` as a class type.
class CloseEvent extends Event {

  /// Declared by `dart:html`. Use `CloseEvent(String type, [ Map? eventInitDict ]);` on `CloseEvent`.
  CloseEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `int? code;` on `CloseEvent`.
  int? code;

  /// Declared by `dart:html`. Use `String? reason;` on `CloseEvent`.
  String? reason;

  /// Declared by `dart:html`. Use `bool? wasClean;` on `CloseEvent`.
  bool? wasClean;

}
