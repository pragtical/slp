import 'dart:html';

/// Use `MediaStreamEvent` from `dart:html` as a class type.
class MediaStreamEvent extends Event {

  /// Declared by `dart:html`. Use `MediaStreamEvent(String type, [ Map? eventInitDict ]);` on `MediaStreamEvent`.
  MediaStreamEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `MediaStream? stream;` on `MediaStreamEvent`.
  MediaStream? stream;

  /// Checks if this type is supported on the current platform.
  bool supported;

}
