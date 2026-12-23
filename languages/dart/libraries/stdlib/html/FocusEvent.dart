import 'dart:html';

/// Use `FocusEvent` from `dart:html` as a class type.
class FocusEvent extends UIEvent {

  /// Declared by `dart:html`. Use `FocusEvent(String type, [ Map? eventInitDict ]);` on `FocusEvent`.
  FocusEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `EventTarget? relatedTarget;` on `FocusEvent`.
  EventTarget? relatedTarget;

}
