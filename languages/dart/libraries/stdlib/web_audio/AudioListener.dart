import 'dart:web_audio';

/// Use `AudioListener` from `dart:web_audio` as a class type.
class AudioListener {

  /// Declared by `dart:web_audio`. Use `AudioParam? forwardX;` on `AudioListener`.
  AudioParam? forwardX;

  /// Declared by `dart:web_audio`. Use `AudioParam? forwardY;` on `AudioListener`.
  AudioParam? forwardY;

  /// Declared by `dart:web_audio`. Use `AudioParam? forwardZ;` on `AudioListener`.
  AudioParam? forwardZ;

  /// Declared by `dart:web_audio`. Use `AudioParam? positionX;` on `AudioListener`.
  AudioParam? positionX;

  /// Declared by `dart:web_audio`. Use `AudioParam? positionY;` on `AudioListener`.
  AudioParam? positionY;

  /// Declared by `dart:web_audio`. Use `AudioParam? positionZ;` on `AudioListener`.
  AudioParam? positionZ;

  /// Declared by `dart:web_audio`. Use `void setOrientation(num x, num y, num z, num xUp, num yUp, num zUp,);` on `AudioListener`.
  void setOrientation(num x, num y, num z, num xUp, num yUp, num zUp,);

  /// Declared by `dart:web_audio`. Use `void setPosition(num x, num y, num z);` on `AudioListener`.
  void setPosition(num x, num y, num z);

  /// Declared by `dart:web_audio`. Use `AudioParam? upX;` on `AudioListener`.
  AudioParam? upX;

  /// Declared by `dart:web_audio`. Use `AudioParam? upY;` on `AudioListener`.
  AudioParam? upY;

  /// Declared by `dart:web_audio`. Use `AudioParam? upZ;` on `AudioListener`.
  AudioParam? upZ;

}
