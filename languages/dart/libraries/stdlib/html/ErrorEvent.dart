import 'dart:html';

/// Use `ErrorEvent` from `dart:html` as a class type.
class ErrorEvent extends Event {

  /// Declared by `dart:html`. Use `ErrorEvent(String type, [ Map? eventInitDict ]);` on `ErrorEvent`.
  ErrorEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `int? colno;` on `ErrorEvent`.
  int? colno;

  /// Declared by `dart:html`. Use `Object? error;` on `ErrorEvent`.
  Object? error;

  /// Declared by `dart:html`. Use `String? filename;` on `ErrorEvent`.
  String? filename;

  /// Declared by `dart:html`. Use `int? lineno;` on `ErrorEvent`.
  int? lineno;

  /// Declared by `dart:html`. Use `String? message;` on `ErrorEvent`.
  String? message;

}
