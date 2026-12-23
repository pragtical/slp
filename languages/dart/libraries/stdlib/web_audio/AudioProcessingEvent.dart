import 'dart:web_audio';

/// Use `AudioProcessingEvent` from `dart:web_audio` as a class type.
class AudioProcessingEvent extends Event {

  /// Declared by `dart:web_audio`. Use `AudioProcessingEvent(String type, Map eventInitDict);` on `AudioProcessingEvent`.
  AudioProcessingEvent(String type, Map eventInitDict);

  /// Declared by `dart:web_audio`. Use `AudioBuffer? inputBuffer;` on `AudioProcessingEvent`.
  AudioBuffer? inputBuffer;

  /// Declared by `dart:web_audio`. Use `AudioBuffer? outputBuffer;` on `AudioProcessingEvent`.
  AudioBuffer? outputBuffer;

  /// Declared by `dart:web_audio`. Use `num? playbackTime;` on `AudioProcessingEvent`.
  num? playbackTime;

}
