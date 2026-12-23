import 'dart:web_audio';

/// Use `AudioParam` from `dart:web_audio` as a class type.
class AudioParam {

  /// Declared by `dart:web_audio`. Use `AudioParam cancelAndHoldAtTime(num startTime);` on `AudioParam`.
  AudioParam cancelAndHoldAtTime(num startTime);

  /// Declared by `dart:web_audio`. Use `AudioParam cancelScheduledValues(num startTime);` on `AudioParam`.
  AudioParam cancelScheduledValues(num startTime);

  /// Declared by `dart:web_audio`. Use `num? defaultValue;` on `AudioParam`.
  num? defaultValue;

  /// Declared by `dart:web_audio`. Use `AudioParam exponentialRampToValueAtTime(num value, num time);` on `AudioParam`.
  AudioParam exponentialRampToValueAtTime(num value, num time);

  /// Declared by `dart:web_audio`. Use `AudioParam linearRampToValueAtTime(num value, num time);` on `AudioParam`.
  AudioParam linearRampToValueAtTime(num value, num time);

  /// Declared by `dart:web_audio`. Use `num? maxValue;` on `AudioParam`.
  num? maxValue;

  /// Declared by `dart:web_audio`. Use `num? minValue;` on `AudioParam`.
  num? minValue;

  /// Declared by `dart:web_audio`. Use `AudioParam setTargetAtTime(num target, num time, num timeConstant);` on `AudioParam`.
  AudioParam setTargetAtTime(num target, num time, num timeConstant);

  /// Declared by `dart:web_audio`. Use `AudioParam setValueAtTime(num value, num time);` on `AudioParam`.
  AudioParam setValueAtTime(num value, num time);

  /// Declared by `dart:web_audio`. Use `AudioParam setValueCurveAtTime(List<num> values, num time, num duration);` on `AudioParam`.
  AudioParam setValueCurveAtTime(List<num> values, num time, num duration);

  /// Declared by `dart:web_audio`. Use `num? value;` on `AudioParam`.
  num? value;

}
