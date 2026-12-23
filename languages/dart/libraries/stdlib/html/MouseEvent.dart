import 'dart:html';

/// Use `MouseEvent` from `dart:html` as a class type.
class MouseEvent extends UIEvent {

  /// Declared by `dart:html`. Use `MouseEvent(String type, { Window? view, int detail = 0, int screenX = 0, int screenY = 0, int clientX = 0, int clientY = 0, int button = 0, bool canBubble = true, bool cancelable = true, bool ctrlKey = false, bool altKey = false, bool shiftKey = false, bool metaKey = false, EventTarget? relatedTarget, });` on `MouseEvent`.
  MouseEvent(String type, { Window? view, int detail = 0, int screenX = 0, int screenY = 0, int clientX = 0, int clientY = 0, int button = 0, bool canBubble = true, bool cancelable = true, bool ctrlKey = false, bool altKey = false, bool shiftKey = false, bool metaKey = false, EventTarget? relatedTarget, });

  /// Declared by `dart:html`. Use `bool altKey;` on `MouseEvent`.
  bool altKey;

  /// Declared by `dart:html`. Use `int button;` on `MouseEvent`.
  int button;

  /// Declared by `dart:html`. Use `int? buttons;` on `MouseEvent`.
  int? buttons;

  /// Declared by `dart:html`. Use `Point<num> client;` on `MouseEvent`.
  Point<num> client;

  /// Declared by `dart:html`. Use `bool ctrlKey;` on `MouseEvent`.
  bool ctrlKey;

  /// Declared by `dart:html`. Use `DataTransfer dataTransfer;` on `MouseEvent`.
  DataTransfer dataTransfer;

  /// The nonstandard way to access the element that the mouse comes from in the case of a `mouseover` event.
  ///
  /// This member is deprecated and not cross-browser compatible; use relatedTarget to get the same information in the standard way.
  Node? fromElement;

  /// Declared by `dart:html`. Use `bool getModifierState(String keyArg);` on `MouseEvent`.
  bool getModifierState(String keyArg);

  /// Declared by `dart:html`. Use `Point<num> layer;` on `MouseEvent`.
  Point<num> layer;

  /// Declared by `dart:html`. Use `bool metaKey;` on `MouseEvent`.
  bool metaKey;

  /// Declared by `dart:html`. Use `Point<num> movement;` on `MouseEvent`.
  Point<num> movement;

  /// The coordinates of the mouse pointer in target node coordinates.
  ///
  /// This value may vary between platforms if the target node moves after the event has fired or if the element has CSS transforms affecting it.
  Point<num> offset;

  /// Declared by `dart:html`. Use `Point<num> page;` on `MouseEvent`.
  Point<num> page;

  /// Declared by `dart:html`. Use `String? region;` on `MouseEvent`.
  String? region;

  /// Declared by `dart:html`. Use `EventTarget? relatedTarget;` on `MouseEvent`.
  EventTarget? relatedTarget;

  /// Declared by `dart:html`. Use `Point<num> screen;` on `MouseEvent`.
  Point<num> screen;

  /// Declared by `dart:html`. Use `bool shiftKey;` on `MouseEvent`.
  bool shiftKey;

  /// The nonstandard way to access the element that the mouse goes to in the case of a `mouseout` event.
  ///
  /// This member is deprecated and not cross-browser compatible; use relatedTarget to get the same information in the standard way.
  Node? toElement;

}
