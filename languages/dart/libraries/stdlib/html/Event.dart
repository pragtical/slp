import 'dart:html';

/// Use `Event` from `dart:html` as a class type.
class Event {

  /// This event is being handled by the event target.
  static const int AT_TARGET;

  /// This event is bubbling up through the target's ancestors.
  static const int BUBBLING_PHASE;

  /// This event is propagating through the target's ancestors, starting from the document.
  static const int CAPTURING_PHASE;

  /// Creates a new Event object of the specified type.
  ///
  /// This is analogous to document.createEvent. Normally events should be created via their constructors, if available.
  Event.eventType(String type, String name, { bool canBubble = true, bool cancelable = true, });

  /// Declared by `dart:html`. Use `Event(String type, { bool canBubble = true, bool cancelable = true, });` on `Event`.
  Event(String type, { bool canBubble = true, bool cancelable = true, });

  /// Declared by `dart:html`. Use `bool? bubbles;` on `Event`.
  bool? bubbles;

  /// Declared by `dart:html`. Use `bool? cancelable;` on `Event`.
  bool? cancelable;

  /// Declared by `dart:html`. Use `bool? composed;` on `Event`.
  bool? composed;

  /// Declared by `dart:html`. Use `List<EventTarget> composedPath();` on `Event`.
  List<EventTarget> composedPath();

  /// Declared by `dart:html`. Use `EventTarget? currentTarget;` on `Event`.
  EventTarget? currentTarget;

  /// Declared by `dart:html`. Use `bool defaultPrevented;` on `Event`.
  bool defaultPrevented;

  /// Declared by `dart:html`. Use `int eventPhase;` on `Event`.
  int eventPhase;

  /// Declared by `dart:html`. Use `bool? isTrusted;` on `Event`.
  bool? isTrusted;

  /// A pointer to the element whose CSS selector matched within which an event was fired. If this Event was not associated with any Event delegation, accessing this value will throw an UnsupportedError.
  Element matchingTarget;

  /// Declared by `dart:html`. Use `List<EventTarget> path;` on `Event`.
  List<EventTarget> path;

  /// Declared by `dart:html`. Use `void preventDefault();` on `Event`.
  void preventDefault();

  /// Declared by `dart:html`. Use `void stopImmediatePropagation();` on `Event`.
  void stopImmediatePropagation();

  /// Declared by `dart:html`. Use `void stopPropagation();` on `Event`.
  void stopPropagation();

  /// Declared by `dart:html`. Use `EventTarget? target;` on `Event`.
  EventTarget? target;

  /// Declared by `dart:html`. Use `num? timeStamp;` on `Event`.
  num? timeStamp;

  /// Declared by `dart:html`. Use `String type;` on `Event`.
  String type;

}
