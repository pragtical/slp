import 'dart:web_audio';

/// Use `OfflineAudioCompletionEvent` from `dart:web_audio` as a class type.
class OfflineAudioCompletionEvent extends Event {

  /// Declared by `dart:web_audio`. Use `OfflineAudioCompletionEvent(String type, Map eventInitDict);` on `OfflineAudioCompletionEvent`.
  OfflineAudioCompletionEvent(String type, Map eventInitDict);

  /// Declared by `dart:web_audio`. Use `AudioBuffer? renderedBuffer;` on `OfflineAudioCompletionEvent`.
  AudioBuffer? renderedBuffer;

}
