import 'dart:web_audio';

/// Use `AudioBuffer` from `dart:web_audio` as a class type.
class AudioBuffer {

  /// Declared by `dart:web_audio`. Use `AudioBuffer(Map options);` on `AudioBuffer`.
  AudioBuffer(Map options);

  /// Declared by `dart:web_audio`. Use `void copyFromChannel(Float32List destination, int channelNumber, [ int? startInChannel ]);` on `AudioBuffer`.
  void copyFromChannel(Float32List destination, int channelNumber, [ int? startInChannel ]);

  /// Declared by `dart:web_audio`. Use `void copyToChannel(Float32List source, int channelNumber, [ int? startInChannel ]);` on `AudioBuffer`.
  void copyToChannel(Float32List source, int channelNumber, [ int? startInChannel ]);

  /// Declared by `dart:web_audio`. Use `num? duration;` on `AudioBuffer`.
  num? duration;

  /// Declared by `dart:web_audio`. Use `Float32List getChannelData(int channelIndex);` on `AudioBuffer`.
  Float32List getChannelData(int channelIndex);

  /// Declared by `dart:web_audio`. Use `int? length;` on `AudioBuffer`.
  int? length;

  /// Declared by `dart:web_audio`. Use `int? numberOfChannels;` on `AudioBuffer`.
  int? numberOfChannels;

  /// Declared by `dart:web_audio`. Use `num? sampleRate;` on `AudioBuffer`.
  num? sampleRate;

}
