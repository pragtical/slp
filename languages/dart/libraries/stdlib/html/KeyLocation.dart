import 'dart:html';

/// Defines the standard key locations returned by KeyboardEvent.getKeyLocation.
class KeyLocation {

  /// The event key originated on a game controller or a joystick on a mobile device.
  static const int JOYSTICK;

  /// Declared by `dart:html`. Use `KeyLocation();` on `KeyLocation`.
  KeyLocation();

  /// The event key is in the left key location.
  static const int LEFT;

  /// The event key originated on a mobile device, either on a physical keypad or a virtual keyboard.
  static const int MOBILE;

  /// The event key originated on the numeric keypad or with a virtual key corresponding to the numeric keypad.
  static const int NUMPAD;

  /// The event key is in the right key location.
  static const int RIGHT;

  /// The event key is not distinguished as the left or right version of the key, and did not originate from the numeric keypad (or did not originate with a virtual key corresponding to the numeric keypad).
  static const int STANDARD;

}
