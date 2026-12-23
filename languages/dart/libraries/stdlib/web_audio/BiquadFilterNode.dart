import 'dart:web_audio';

/// Use `BiquadFilterNode` from `dart:web_audio` as a class type.
class BiquadFilterNode extends AudioNode {

  /// Declared by `dart:web_audio`. Use `BiquadFilterNode(BaseAudioContext context, [ Map? options ]);` on `BiquadFilterNode`.
  BiquadFilterNode(BaseAudioContext context, [ Map? options ]);

  /// Declared by `dart:web_audio`. Use `AudioParam? Q;` on `BiquadFilterNode`.
  AudioParam? Q;

  /// Declared by `dart:web_audio`. Use `AudioParam? detune;` on `BiquadFilterNode`.
  AudioParam? detune;

  /// Declared by `dart:web_audio`. Use `AudioParam? frequency;` on `BiquadFilterNode`.
  AudioParam? frequency;

  /// Declared by `dart:web_audio`. Use `AudioParam? gain;` on `BiquadFilterNode`.
  AudioParam? gain;

  /// Declared by `dart:web_audio`. Use `void getFrequencyResponse(Float32List frequencyHz, Float32List magResponse, Float32List phaseResponse);` on `BiquadFilterNode`.
  void getFrequencyResponse(Float32List frequencyHz, Float32List magResponse, Float32List phaseResponse);

  /// Declared by `dart:web_audio`. Use `String? type;` on `BiquadFilterNode`.
  String? type;

}
