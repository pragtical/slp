import 'dart:html';

/// Use `ExtendableEvent` from `dart:html` as a class type.
class ExtendableEvent extends Event {

  /// Declared by `dart:html`. Use `ExtendableEvent(String type, [ Map? eventInitDict ]);` on `ExtendableEvent`.
  ExtendableEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `void waitUntil(Future f);` on `ExtendableEvent`.
  void waitUntil(Future f);

}
