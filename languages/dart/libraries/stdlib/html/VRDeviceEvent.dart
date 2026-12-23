import 'dart:html';

/// Use `VRDeviceEvent` from `dart:html` as a class type.
class VRDeviceEvent extends Event {

  /// Declared by `dart:html`. Use `VRDeviceEvent(String type, Map eventInitDict);` on `VRDeviceEvent`.
  VRDeviceEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `VRDevice? device;` on `VRDeviceEvent`.
  VRDevice? device;

}
