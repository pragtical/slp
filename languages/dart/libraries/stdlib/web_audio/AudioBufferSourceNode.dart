import 'dart:web_audio';

/// Use `AudioBufferSourceNode` from `dart:web_audio` as a class type.
class AudioBufferSourceNode extends AudioScheduledSourceNode {

  /// Declared by `dart:web_audio`. Use `AudioBufferSourceNode(BaseAudioContext context, [ Map? options ]);` on `AudioBufferSourceNode`.
  AudioBufferSourceNode(BaseAudioContext context, [ Map? options ]);

  /// Declared by `dart:web_audio`. Use `AudioBuffer? buffer;` on `AudioBufferSourceNode`.
  AudioBuffer? buffer;

  /// Declared by `dart:web_audio`. Use `AudioParam? detune;` on `AudioBufferSourceNode`.
  AudioParam? detune;

  /// Declared by `dart:web_audio`. Use `bool? loop;` on `AudioBufferSourceNode`.
  bool? loop;

  /// Declared by `dart:web_audio`. Use `num? loopEnd;` on `AudioBufferSourceNode`.
  num? loopEnd;

  /// Declared by `dart:web_audio`. Use `num? loopStart;` on `AudioBufferSourceNode`.
  num? loopStart;

  /// Declared by `dart:web_audio`. Use `AudioParam? playbackRate;` on `AudioBufferSourceNode`.
  AudioParam? playbackRate;

  /// Declared by `dart:web_audio`. Use `void start([ num? when, num? grainOffset, num? grainDuration ]);` on `AudioBufferSourceNode`.
  void start([ num? when, num? grainOffset, num? grainDuration ]);

}
