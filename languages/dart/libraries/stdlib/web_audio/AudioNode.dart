import 'dart:web_audio';

/// Use `AudioNode` from `dart:web_audio` as a class type.
class AudioNode extends EventTarget {

  /// Declared by `dart:web_audio`. Use `int? channelCount;` on `AudioNode`.
  int? channelCount;

  /// Declared by `dart:web_audio`. Use `String? channelCountMode;` on `AudioNode`.
  String? channelCountMode;

  /// Declared by `dart:web_audio`. Use `String? channelInterpretation;` on `AudioNode`.
  String? channelInterpretation;

  /// Declared by `dart:web_audio`. Use `void connectNode(AudioNode destination, [ int output = 0, int input = 0 ]);` on `AudioNode`.
  void connectNode(AudioNode destination, [ int output = 0, int input = 0 ]);

  /// Declared by `dart:web_audio`. Use `void connectParam(AudioParam destination, [ int output = 0 ]);` on `AudioNode`.
  void connectParam(AudioParam destination, [ int output = 0 ]);

  /// Declared by `dart:web_audio`. Use `BaseAudioContext? context;` on `AudioNode`.
  BaseAudioContext? context;

  /// Declared by `dart:web_audio`. Use `void disconnect([ dynamic destination_OR_output, int? output, int? input ]);` on `AudioNode`.
  void disconnect([ dynamic destination_OR_output, int? output, int? input ]);

  /// Declared by `dart:web_audio`. Use `int? numberOfInputs;` on `AudioNode`.
  int? numberOfInputs;

  /// Declared by `dart:web_audio`. Use `int? numberOfOutputs;` on `AudioNode`.
  int? numberOfOutputs;

}
