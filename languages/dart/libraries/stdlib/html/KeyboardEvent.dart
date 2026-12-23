import 'dart:html';

/// An event that describes user interaction with the keyboard.
///
/// The type of the event identifies what kind of interaction occurred.
class KeyboardEvent extends UIEvent {

  /// Declared by `dart:html`. Use `static const int DOM_KEY_LOCATION_LEFT;` on `KeyboardEvent`.
  static const int DOM_KEY_LOCATION_LEFT;

  /// Declared by `dart:html`. Use `static const int DOM_KEY_LOCATION_NUMPAD;` on `KeyboardEvent`.
  static const int DOM_KEY_LOCATION_NUMPAD;

  /// Declared by `dart:html`. Use `static const int DOM_KEY_LOCATION_RIGHT;` on `KeyboardEvent`.
  static const int DOM_KEY_LOCATION_RIGHT;

  /// Declared by `dart:html`. Use `static const int DOM_KEY_LOCATION_STANDARD;` on `KeyboardEvent`.
  static const int DOM_KEY_LOCATION_STANDARD;

  /// Programmatically create a KeyboardEvent.
  ///
  /// Due to browser differences, keyCode, charCode, or keyIdentifier values cannot be specified in this base level constructor. This constructor enables the user to programmatically create and dispatch a KeyboardEvent, but it will not contain any particular key content. For programmatically creating keyboard events with specific key value contents, see the custom Event KeyEvent.
  KeyboardEvent(String type, { Window? view, bool canBubble = true, bool cancelable = true, int? location, int? keyLocation, bool ctrlKey = false, bool altKey = false, bool shiftKey = false, bool metaKey = false, });

  /// Declared by `dart:html`. Use `bool altKey;` on `KeyboardEvent`.
  bool altKey;

  /// Declared by `dart:html`. Use `int charCode;` on `KeyboardEvent`.
  int charCode;

  /// Declared by `dart:html`. Use `String? code;` on `KeyboardEvent`.
  String? code;

  /// Declared by `dart:html`. Use `bool ctrlKey;` on `KeyboardEvent`.
  bool ctrlKey;

  /// Declared by `dart:html`. Use `bool getModifierState(String keyArg);` on `KeyboardEvent`.
  bool getModifierState(String keyArg);

  /// Declared by `dart:html`. Use `bool? isComposing;` on `KeyboardEvent`.
  bool? isComposing;

  /// Declared by `dart:html`. Use `String? key;` on `KeyboardEvent`.
  String? key;

  /// Declared by `dart:html`. Use `int keyCode;` on `KeyboardEvent`.
  int keyCode;

  /// Declared by `dart:html`. Use `int location;` on `KeyboardEvent`.
  int location;

  /// Declared by `dart:html`. Use `bool metaKey;` on `KeyboardEvent`.
  bool metaKey;

  /// Declared by `dart:html`. Use `bool? repeat;` on `KeyboardEvent`.
  bool? repeat;

  /// Declared by `dart:html`. Use `bool shiftKey;` on `KeyboardEvent`.
  bool shiftKey;

  /// Declared by `dart:html`. Use `int? which;` on `KeyboardEvent`.
  int? which;

}
