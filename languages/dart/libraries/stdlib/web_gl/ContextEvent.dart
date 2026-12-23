import 'dart:web_gl';

/// Use `ContextEvent` from `dart:web_gl` as a class type.
class ContextEvent extends Event {

  /// Declared by `dart:web_gl`. Use `ContextEvent(String type, [ Map? eventInit ]);` on `ContextEvent`.
  ContextEvent(String type, [ Map? eventInit ]);

  /// Declared by `dart:web_gl`. Use `String statusMessage;` on `ContextEvent`.
  String statusMessage;

}
