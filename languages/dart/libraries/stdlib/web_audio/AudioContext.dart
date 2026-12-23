import 'dart:web_audio';

/// Use `AudioContext` from `dart:web_audio` as a class type.
class AudioContext extends BaseAudioContext {

  /// Declared by `dart:web_audio`. Use `AudioContext();` on `AudioContext`.
  AudioContext();

  /// Declared by `dart:web_audio`. Use `num? baseLatency;` on `AudioContext`.
  num? baseLatency;

  /// Declared by `dart:web_audio`. Use `Future close();` on `AudioContext`.
  Future close();

  /// Declared by `dart:web_audio`. Use `GainNode createGain();` on `AudioContext`.
  GainNode createGain();

  /// Declared by `dart:web_audio`. Use `ScriptProcessorNode createScriptProcessor([ int? bufferSize, int? numberOfInputChannels, int? numberOfOutputChannels ]);` on `AudioContext`.
  ScriptProcessorNode createScriptProcessor([ int? bufferSize, int? numberOfInputChannels, int? numberOfOutputChannels ]);

  /// Declared by `dart:web_audio`. Use `Future<AudioBuffer> decodeAudioData(ByteBuffer audioData, [ DecodeSuccessCallback? successCallback, DecodeErrorCallback? errorCallback ]);` on `AudioContext`.
  Future<AudioBuffer> decodeAudioData(ByteBuffer audioData, [ DecodeSuccessCallback? successCallback, DecodeErrorCallback? errorCallback ]);

  /// Declared by `dart:web_audio`. Use `Map getOutputTimestamp();` on `AudioContext`.
  Map getOutputTimestamp();

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:web_audio`. Use `Future suspend();` on `AudioContext`.
  Future suspend();

}
