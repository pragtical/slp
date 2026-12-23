import 'dart:web_audio';

/// Use `OscillatorNode` from `dart:web_audio` as a class type.
class OscillatorNode extends AudioScheduledSourceNode {

  /// Declared by `dart:web_audio`. Use `OscillatorNode(BaseAudioContext context, [ Map? options ]);` on `OscillatorNode`.
  OscillatorNode(BaseAudioContext context, [ Map? options ]);

  /// Declared by `dart:web_audio`. Use `AudioParam? detune;` on `OscillatorNode`.
  AudioParam? detune;

  /// Declared by `dart:web_audio`. Use `AudioParam? frequency;` on `OscillatorNode`.
  AudioParam? frequency;

  /// Declared by `dart:web_audio`. Use `void setPeriodicWave(PeriodicWave periodicWave);` on `OscillatorNode`.
  void setPeriodicWave(PeriodicWave periodicWave);

  /// Declared by `dart:web_audio`. Use `String? type;` on `OscillatorNode`.
  String? type;

}
