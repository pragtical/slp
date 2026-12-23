import 'dart:web_audio';

/// Use `AudioWorkletGlobalScope` from `dart:web_audio` as a class type.
class AudioWorkletGlobalScope extends WorkletGlobalScope {

  /// Declared by `dart:web_audio`. Use `num? currentTime;` on `AudioWorkletGlobalScope`.
  num? currentTime;

  /// Declared by `dart:web_audio`. Use `void registerProcessor(String name, Object processorConstructor);` on `AudioWorkletGlobalScope`.
  void registerProcessor(String name, Object processorConstructor);

  /// Declared by `dart:web_audio`. Use `num? sampleRate;` on `AudioWorkletGlobalScope`.
  num? sampleRate;

}
