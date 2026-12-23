import 'dart:html';

/// Use `VRDisplayEvent` from `dart:html` as a class type.
class VRDisplayEvent extends Event {

  /// Declared by `dart:html`. Use `VRDisplayEvent(String type, [ Map? eventInitDict ]);` on `VRDisplayEvent`.
  VRDisplayEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `VRDisplay? display;` on `VRDisplayEvent`.
  VRDisplay? display;

  /// Declared by `dart:html`. Use `String? reason;` on `VRDisplayEvent`.
  String? reason;

}
