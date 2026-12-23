import 'dart:web_audio';

/// Use `AnalyserNode` from `dart:web_audio` as a class type.
class AnalyserNode extends AudioNode {

  /// Declared by `dart:web_audio`. Use `AnalyserNode(BaseAudioContext context, [ Map? options ]);` on `AnalyserNode`.
  AnalyserNode(BaseAudioContext context, [ Map? options ]);

  /// Declared by `dart:web_audio`. Use `int? fftSize;` on `AnalyserNode`.
  int? fftSize;

  /// Declared by `dart:web_audio`. Use `int? frequencyBinCount;` on `AnalyserNode`.
  int? frequencyBinCount;

  /// Declared by `dart:web_audio`. Use `void getByteFrequencyData(Uint8List array);` on `AnalyserNode`.
  void getByteFrequencyData(Uint8List array);

  /// Declared by `dart:web_audio`. Use `void getByteTimeDomainData(Uint8List array);` on `AnalyserNode`.
  void getByteTimeDomainData(Uint8List array);

  /// Declared by `dart:web_audio`. Use `void getFloatFrequencyData(Float32List array);` on `AnalyserNode`.
  void getFloatFrequencyData(Float32List array);

  /// Declared by `dart:web_audio`. Use `void getFloatTimeDomainData(Float32List array);` on `AnalyserNode`.
  void getFloatTimeDomainData(Float32List array);

  /// Declared by `dart:web_audio`. Use `num? maxDecibels;` on `AnalyserNode`.
  num? maxDecibels;

  /// Declared by `dart:web_audio`. Use `num? minDecibels;` on `AnalyserNode`.
  num? minDecibels;

  /// Declared by `dart:web_audio`. Use `num? smoothingTimeConstant;` on `AnalyserNode`.
  num? smoothingTimeConstant;

}
