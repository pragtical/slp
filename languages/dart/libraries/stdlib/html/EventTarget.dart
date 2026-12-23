import 'dart:html';

/// Base class for all browser objects that support events.
///
/// Use the on property to add, and remove events for compile-time type checks and a more concise API.
class EventTarget {

  /// Declared by `dart:html`. Use `void addEventListener(String type, EventListener? listener, [ bool? useCapture ]);` on `EventTarget`.
  void addEventListener(String type, EventListener? listener, [ bool? useCapture ]);

  /// Declared by `dart:html`. Use `bool dispatchEvent(Event event);` on `EventTarget`.
  bool dispatchEvent(Event event);

  /// This is an ease-of-use accessor for event streams which should only be used when an explicit accessor is not available.
  Events on;

  /// Declared by `dart:html`. Use `void removeEventListener(String type, EventListener? listener, [ bool? useCapture ]);` on `EventTarget`.
  void removeEventListener(String type, EventListener? listener, [ bool? useCapture ]);

}
