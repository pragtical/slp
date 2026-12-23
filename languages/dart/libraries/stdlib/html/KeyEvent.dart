import 'dart:html';

/// A custom KeyboardEvent that attempts to eliminate cross-browser inconsistencies, and also provide both keyCode and charCode information for all key events (when such information can be determined).
///
/// KeyEvent tries to provide a higher level, more polished keyboard event information on top of the "raw" KeyboardEvent.
class KeyEvent implements KeyboardEvent, Event {

  /// Programmatically create a new KeyEvent (and KeyboardEvent).
  KeyEvent(String type, { Window? view, bool canBubble = true, bool cancelable = true, int keyCode = 0, int charCode = 0, int location = 1, bool ctrlKey = false, bool altKey = false, bool shiftKey = false, bool metaKey = false, EventTarget? currentTarget, });

  /// Construct a KeyEvent with `parent` as the event we're emulating.
  KeyEvent.wrap(KeyboardEvent parent);

  /// Calculated value of whether the alt key is pressed is for this event.
  bool altKey;

  /// Declared by `dart:html`. Use `bool bubbles;` on `KeyEvent`.
  bool bubbles;

  /// Declared by `dart:html`. Use `bool canUseDispatchEvent;` on `KeyEvent`.
  bool canUseDispatchEvent;

  /// Declared by `dart:html`. Use `bool cancelable;` on `KeyEvent`.
  bool cancelable;

  /// Calculated value of what the estimated charCode is for this event.
  int charCode;

  /// Declared by `dart:html`. Use `String code;` on `KeyEvent`.
  String code;

  /// Declared by `dart:html`. Use `bool composed;` on `KeyEvent`.
  bool composed;

  /// Declared by `dart:html`. Use `List<EventTarget> composedPath();` on `KeyEvent`.
  List<EventTarget> composedPath();

  /// True if the ctrl key is pressed during this event.
  bool ctrlKey;

  /// The currently registered target for this event.
  EventTarget? currentTarget;

  /// Declared by `dart:html`. Use `bool defaultPrevented;` on `KeyEvent`.
  bool defaultPrevented;

  /// Declared by `dart:html`. Use `int detail;` on `KeyEvent`.
  int detail;

  /// Declared by `dart:html`. Use `int eventPhase;` on `KeyEvent`.
  int eventPhase;

  /// Declared by `dart:html`. Use `bool getModifierState(String keyArgument);` on `KeyEvent`.
  bool getModifierState(String keyArgument);

  /// Declared by `dart:html`. Use `bool isComposed;` on `KeyEvent`.
  bool isComposed;

  /// Declared by `dart:html`. Use `bool isComposing;` on `KeyEvent`.
  bool isComposing;

  /// Declared by `dart:html`. Use `bool isTrusted;` on `KeyEvent`.
  bool isTrusted;

  /// Declared by `dart:html`. Use `String key;` on `KeyEvent`.
  String key;

  /// Calculated value of what the estimated keyCode is for this event.
  int keyCode;

  /// Accessor to provide a stream of KeyEvents on the desired target.
  EventStreamProvider<KeyEvent> keyDownEvent;

  /// Accessor to provide a stream of KeyEvents on the desired target.
  EventStreamProvider<KeyEvent> keyPressEvent;

  /// Accessor to provide a stream of KeyEvents on the desired target.
  EventStreamProvider<KeyEvent> keyUpEvent;

  /// Accessor to the part of the keyboard that the key was pressed from (one of KeyLocation.STANDARD, KeyLocation.RIGHT, KeyLocation.LEFT, KeyLocation.NUMPAD, KeyLocation.MOBILE, KeyLocation.JOYSTICK).
  int location;

  /// A pointer to the element whose CSS selector matched within which an event was fired. If this Event was not associated with any Event delegation, accessing this value will throw an UnsupportedError.
  Element matchingTarget;

  /// True if the Meta (or Mac command) key is pressed during this event.
  bool metaKey;

  /// This event's path, taking into account shadow DOM.
  List<Node> path;

  /// Declared by `dart:html`. Use `void preventDefault();` on `KeyEvent`.
  void preventDefault();

  /// Declared by `dart:html`. Use `bool repeat;` on `KeyEvent`.
  bool repeat;

  /// True if the shift key was pressed during this event.
  bool shiftKey;

  /// Declared by `dart:html`. Use `InputDeviceCapabilities? sourceCapabilities;` on `KeyEvent`.
  InputDeviceCapabilities? sourceCapabilities;

  /// Declared by `dart:html`. Use `void stopImmediatePropagation();` on `KeyEvent`.
  void stopImmediatePropagation();

  /// Declared by `dart:html`. Use `void stopPropagation();` on `KeyEvent`.
  void stopPropagation();

  /// Declared by `dart:html`. Use `EventTarget? target;` on `KeyEvent`.
  EventTarget? target;

  /// Declared by `dart:html`. Use `double timeStamp;` on `KeyEvent`.
  double timeStamp;

  /// Declared by `dart:html`. Use `String type;` on `KeyEvent`.
  String type;

  /// Declared by `dart:html`. Use `WindowBase? view;` on `KeyEvent`.
  WindowBase? view;

  /// Calculated value of what the estimated keyCode is for this event.
  int which;

  /// Declared by `dart:html`. Use `Event wrapped;` on `KeyEvent`.
  Event wrapped;

}
