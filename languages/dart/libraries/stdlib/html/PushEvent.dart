import 'dart:html';

/// Use `PushEvent` from `dart:html` as a class type.
class PushEvent extends ExtendableEvent {

  /// Declared by `dart:html`. Use `PushEvent(String type, [ Map? eventInitDict ]);` on `PushEvent`.
  PushEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `PushMessageData? data;` on `PushEvent`.
  PushMessageData? data;

}
