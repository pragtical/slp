import 'dart:html';

/// Use `VRSessionEvent` from `dart:html` as a class type.
class VRSessionEvent extends Event {

  /// Declared by `dart:html`. Use `VRSessionEvent(String type, Map eventInitDict);` on `VRSessionEvent`.
  VRSessionEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `VRSession? session;` on `VRSessionEvent`.
  VRSession? session;

}
