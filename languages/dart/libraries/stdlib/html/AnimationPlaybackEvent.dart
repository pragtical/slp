import 'dart:html';

/// Use `AnimationPlaybackEvent` from `dart:html` as a class type.
class AnimationPlaybackEvent extends Event {

  /// Declared by `dart:html`. Use `AnimationPlaybackEvent(String type, [ Map? eventInitDict ]);` on `AnimationPlaybackEvent`.
  AnimationPlaybackEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `num? currentTime;` on `AnimationPlaybackEvent`.
  num? currentTime;

  /// Declared by `dart:html`. Use `num? timelineTime;` on `AnimationPlaybackEvent`.
  num? timelineTime;

}
