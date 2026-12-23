import 'dart:html';

/// Use `AnimationEvent` from `dart:html` as a class type.
class AnimationEvent extends Event {

  /// Declared by `dart:html`. Use `AnimationEvent(String type, [ Map? eventInitDict ]);` on `AnimationEvent`.
  AnimationEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `String? animationName;` on `AnimationEvent`.
  String? animationName;

  /// Declared by `dart:html`. Use `num? elapsedTime;` on `AnimationEvent`.
  num? elapsedTime;

}
