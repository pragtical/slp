import 'dart:html';

/// Use `VRSession` from `dart:html` as a class type.
class VRSession extends EventTarget {

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> blurEvent;` on `VRSession`.
  static const EventStreamProvider<Event> blurEvent;

  /// Declared by `dart:html`. Use `num? depthFar;` on `VRSession`.
  num? depthFar;

  /// Declared by `dart:html`. Use `num? depthNear;` on `VRSession`.
  num? depthNear;

  /// Declared by `dart:html`. Use `VRDevice? device;` on `VRSession`.
  VRDevice? device;

  /// Declared by `dart:html`. Use `Future end();` on `VRSession`.
  Future end();

  /// Declared by `dart:html`. Use `bool? exclusive;` on `VRSession`.
  bool? exclusive;

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> focusEvent;` on `VRSession`.
  static const EventStreamProvider<Event> focusEvent;

  /// Declared by `dart:html`. Use `Stream<Event> onBlur;` on `VRSession`.
  Stream<Event> onBlur;

  /// Declared by `dart:html`. Use `Stream<Event> onFocus;` on `VRSession`.
  Stream<Event> onFocus;

  /// Declared by `dart:html`. Use `Future requestFrameOfReference(String type, [ Map? options ]);` on `VRSession`.
  Future requestFrameOfReference(String type, [ Map? options ]);

}
