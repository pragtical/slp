import 'dart:html';

/// Use `TransitionEvent` from `dart:html` as a class type.
class TransitionEvent extends Event {

  /// Declared by `dart:html`. Use `TransitionEvent(String type, [ Map? eventInitDict ]);` on `TransitionEvent`.
  TransitionEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `num? elapsedTime;` on `TransitionEvent`.
  num? elapsedTime;

  /// Declared by `dart:html`. Use `String? propertyName;` on `TransitionEvent`.
  String? propertyName;

  /// Declared by `dart:html`. Use `String? pseudoElement;` on `TransitionEvent`.
  String? pseudoElement;

}
