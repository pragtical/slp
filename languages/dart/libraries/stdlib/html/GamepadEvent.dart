import 'dart:html';

/// Use `GamepadEvent` from `dart:html` as a class type.
class GamepadEvent extends Event {

  /// Declared by `dart:html`. Use `GamepadEvent(String type, [ Map? eventInitDict ]);` on `GamepadEvent`.
  GamepadEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `Gamepad? gamepad;` on `GamepadEvent`.
  Gamepad? gamepad;

}
