import 'dart:html';

/// Use `VRDisplay` from `dart:html` as a class type.
class VRDisplay extends EventTarget {

  /// Declared by `dart:html`. Use `void cancelAnimationFrame(int handle);` on `VRDisplay`.
  void cancelAnimationFrame(int handle);

  /// Declared by `dart:html`. Use `VRDisplayCapabilities? capabilities;` on `VRDisplay`.
  VRDisplayCapabilities? capabilities;

  /// Declared by `dart:html`. Use `num? depthFar;` on `VRDisplay`.
  num? depthFar;

  /// Declared by `dart:html`. Use `num? depthNear;` on `VRDisplay`.
  num? depthNear;

  /// Declared by `dart:html`. Use `int? displayId;` on `VRDisplay`.
  int? displayId;

  /// Declared by `dart:html`. Use `String? displayName;` on `VRDisplay`.
  String? displayName;

  /// Declared by `dart:html`. Use `Future exitPresent();` on `VRDisplay`.
  Future exitPresent();

  /// Declared by `dart:html`. Use `VREyeParameters getEyeParameters(String whichEye);` on `VRDisplay`.
  VREyeParameters getEyeParameters(String whichEye);

  /// Declared by `dart:html`. Use `bool getFrameData(VRFrameData frameData);` on `VRDisplay`.
  bool getFrameData(VRFrameData frameData);

  /// Declared by `dart:html`. Use `List<Map> getLayers();` on `VRDisplay`.
  List<Map> getLayers();

  /// Declared by `dart:html`. Use `bool? isPresenting;` on `VRDisplay`.
  bool? isPresenting;

  /// Declared by `dart:html`. Use `int requestAnimationFrame(FrameRequestCallback callback);` on `VRDisplay`.
  int requestAnimationFrame(FrameRequestCallback callback);

  /// Declared by `dart:html`. Use `Future requestPresent(List<Map> layers);` on `VRDisplay`.
  Future requestPresent(List<Map> layers);

  /// Declared by `dart:html`. Use `VRStageParameters? stageParameters;` on `VRDisplay`.
  VRStageParameters? stageParameters;

  /// Declared by `dart:html`. Use `void submitFrame();` on `VRDisplay`.
  void submitFrame();

}
