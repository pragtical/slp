import 'dart:web_audio';

/// Use `OfflineAudioContext` from `dart:web_audio` as a class type.
class OfflineAudioContext extends BaseAudioContext {

  /// Declared by `dart:web_audio`. Use `OfflineAudioContext(dynamic numberOfChannels_OR_options, [ int? numberOfFrames, num? sampleRate ]);` on `OfflineAudioContext`.
  OfflineAudioContext(dynamic numberOfChannels_OR_options, [ int? numberOfFrames, num? sampleRate ]);

  /// Declared by `dart:web_audio`. Use `int? length;` on `OfflineAudioContext`.
  int? length;

  /// Declared by `dart:web_audio`. Use `Future<AudioBuffer> startRendering();` on `OfflineAudioContext`.
  Future<AudioBuffer> startRendering();

  /// Declared by `dart:web_audio`. Use `Future suspendFor(num suspendTime);` on `OfflineAudioContext`.
  Future suspendFor(num suspendTime);

}
