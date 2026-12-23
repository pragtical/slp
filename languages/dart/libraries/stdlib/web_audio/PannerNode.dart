import 'dart:web_audio';

/// Use `PannerNode` from `dart:web_audio` as a class type.
class PannerNode extends AudioNode {

  /// Declared by `dart:web_audio`. Use `PannerNode(BaseAudioContext context, [ Map? options ]);` on `PannerNode`.
  PannerNode(BaseAudioContext context, [ Map? options ]);

  /// Declared by `dart:web_audio`. Use `num? coneInnerAngle;` on `PannerNode`.
  num? coneInnerAngle;

  /// Declared by `dart:web_audio`. Use `num? coneOuterAngle;` on `PannerNode`.
  num? coneOuterAngle;

  /// Declared by `dart:web_audio`. Use `num? coneOuterGain;` on `PannerNode`.
  num? coneOuterGain;

  /// Declared by `dart:web_audio`. Use `String? distanceModel;` on `PannerNode`.
  String? distanceModel;

  /// Declared by `dart:web_audio`. Use `num? maxDistance;` on `PannerNode`.
  num? maxDistance;

  /// Declared by `dart:web_audio`. Use `AudioParam? orientationX;` on `PannerNode`.
  AudioParam? orientationX;

  /// Declared by `dart:web_audio`. Use `AudioParam? orientationY;` on `PannerNode`.
  AudioParam? orientationY;

  /// Declared by `dart:web_audio`. Use `AudioParam? orientationZ;` on `PannerNode`.
  AudioParam? orientationZ;

  /// Declared by `dart:web_audio`. Use `String? panningModel;` on `PannerNode`.
  String? panningModel;

  /// Declared by `dart:web_audio`. Use `AudioParam? positionX;` on `PannerNode`.
  AudioParam? positionX;

  /// Declared by `dart:web_audio`. Use `AudioParam? positionY;` on `PannerNode`.
  AudioParam? positionY;

  /// Declared by `dart:web_audio`. Use `AudioParam? positionZ;` on `PannerNode`.
  AudioParam? positionZ;

  /// Declared by `dart:web_audio`. Use `num? refDistance;` on `PannerNode`.
  num? refDistance;

  /// Declared by `dart:web_audio`. Use `num? rolloffFactor;` on `PannerNode`.
  num? rolloffFactor;

  /// Declared by `dart:web_audio`. Use `void setOrientation(num x, num y, num z);` on `PannerNode`.
  void setOrientation(num x, num y, num z);

  /// Declared by `dart:web_audio`. Use `void setPosition(num x, num y, num z);` on `PannerNode`.
  void setPosition(num x, num y, num z);

}
