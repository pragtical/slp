import 'dart:web_audio';

/// Use `IirFilterNode` from `dart:web_audio` as a class type.
class IirFilterNode extends AudioNode {

  /// Declared by `dart:web_audio`. Use `IirFilterNode(BaseAudioContext context, Map options);` on `IirFilterNode`.
  IirFilterNode(BaseAudioContext context, Map options);

  /// Declared by `dart:web_audio`. Use `void getFrequencyResponse(Float32List frequencyHz, Float32List magResponse, Float32List phaseResponse);` on `IirFilterNode`.
  void getFrequencyResponse(Float32List frequencyHz, Float32List magResponse, Float32List phaseResponse);

}
