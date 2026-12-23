import 'dart:web_audio';

/// Use `DynamicsCompressorNode` from `dart:web_audio` as a class type.
class DynamicsCompressorNode extends AudioNode {

  /// Declared by `dart:web_audio`. Use `DynamicsCompressorNode(BaseAudioContext context, [ Map? options ]);` on `DynamicsCompressorNode`.
  DynamicsCompressorNode(BaseAudioContext context, [ Map? options ]);

  /// Declared by `dart:web_audio`. Use `AudioParam? attack;` on `DynamicsCompressorNode`.
  AudioParam? attack;

  /// Declared by `dart:web_audio`. Use `AudioParam? knee;` on `DynamicsCompressorNode`.
  AudioParam? knee;

  /// Declared by `dart:web_audio`. Use `AudioParam? ratio;` on `DynamicsCompressorNode`.
  AudioParam? ratio;

  /// Declared by `dart:web_audio`. Use `num? reduction;` on `DynamicsCompressorNode`.
  num? reduction;

  /// Declared by `dart:web_audio`. Use `AudioParam? release;` on `DynamicsCompressorNode`.
  AudioParam? release;

  /// Declared by `dart:web_audio`. Use `AudioParam? threshold;` on `DynamicsCompressorNode`.
  AudioParam? threshold;

}
