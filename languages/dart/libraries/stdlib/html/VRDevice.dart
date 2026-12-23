import 'dart:html';

/// Use `VRDevice` from `dart:html` as a class type.
class VRDevice extends EventTarget {

  /// Declared by `dart:html`. Use `String? deviceName;` on `VRDevice`.
  String? deviceName;

  /// Declared by `dart:html`. Use `bool? isExternal;` on `VRDevice`.
  bool? isExternal;

  /// Declared by `dart:html`. Use `Future requestSession([ Map? options ]);` on `VRDevice`.
  Future requestSession([ Map? options ]);

  /// Declared by `dart:html`. Use `Future supportsSession([ Map? options ]);` on `VRDevice`.
  Future supportsSession([ Map? options ]);

}
