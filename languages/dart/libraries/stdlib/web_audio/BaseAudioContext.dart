import 'dart:web_audio';

/// Use `BaseAudioContext` from `dart:web_audio` as a class type.
class BaseAudioContext extends EventTarget {

  /// Declared by `dart:web_audio`. Use `AnalyserNode createAnalyser();` on `BaseAudioContext`.
  AnalyserNode createAnalyser();

  /// Declared by `dart:web_audio`. Use `BiquadFilterNode createBiquadFilter();` on `BaseAudioContext`.
  BiquadFilterNode createBiquadFilter();

  /// Declared by `dart:web_audio`. Use `AudioBuffer createBuffer(int numberOfChannels, int numberOfFrames, num sampleRate);` on `BaseAudioContext`.
  AudioBuffer createBuffer(int numberOfChannels, int numberOfFrames, num sampleRate);

  /// Declared by `dart:web_audio`. Use `AudioBufferSourceNode createBufferSource();` on `BaseAudioContext`.
  AudioBufferSourceNode createBufferSource();

  /// Declared by `dart:web_audio`. Use `ChannelMergerNode createChannelMerger([ int? numberOfInputs ]);` on `BaseAudioContext`.
  ChannelMergerNode createChannelMerger([ int? numberOfInputs ]);

  /// Declared by `dart:web_audio`. Use `ChannelSplitterNode createChannelSplitter([ int? numberOfOutputs ]);` on `BaseAudioContext`.
  ChannelSplitterNode createChannelSplitter([ int? numberOfOutputs ]);

  /// Declared by `dart:web_audio`. Use `ConstantSourceNode createConstantSource();` on `BaseAudioContext`.
  ConstantSourceNode createConstantSource();

  /// Declared by `dart:web_audio`. Use `ConvolverNode createConvolver();` on `BaseAudioContext`.
  ConvolverNode createConvolver();

  /// Declared by `dart:web_audio`. Use `DelayNode createDelay([ num? maxDelayTime ]);` on `BaseAudioContext`.
  DelayNode createDelay([ num? maxDelayTime ]);

  /// Declared by `dart:web_audio`. Use `DynamicsCompressorNode createDynamicsCompressor();` on `BaseAudioContext`.
  DynamicsCompressorNode createDynamicsCompressor();

  /// Declared by `dart:web_audio`. Use `GainNode createGain();` on `BaseAudioContext`.
  GainNode createGain();

  /// Declared by `dart:web_audio`. Use `IirFilterNode createIirFilter(List<num> feedForward, List<num> feedBack);` on `BaseAudioContext`.
  IirFilterNode createIirFilter(List<num> feedForward, List<num> feedBack);

  /// Declared by `dart:web_audio`. Use `MediaElementAudioSourceNode createMediaElementSource(MediaElement mediaElement);` on `BaseAudioContext`.
  MediaElementAudioSourceNode createMediaElementSource(MediaElement mediaElement);

  /// Declared by `dart:web_audio`. Use `MediaStreamAudioDestinationNode createMediaStreamDestination();` on `BaseAudioContext`.
  MediaStreamAudioDestinationNode createMediaStreamDestination();

  /// Declared by `dart:web_audio`. Use `MediaStreamAudioSourceNode createMediaStreamSource(MediaStream mediaStream);` on `BaseAudioContext`.
  MediaStreamAudioSourceNode createMediaStreamSource(MediaStream mediaStream);

  /// Declared by `dart:web_audio`. Use `OscillatorNode createOscillator();` on `BaseAudioContext`.
  OscillatorNode createOscillator();

  /// Declared by `dart:web_audio`. Use `PannerNode createPanner();` on `BaseAudioContext`.
  PannerNode createPanner();

  /// Declared by `dart:web_audio`. Use `PeriodicWave createPeriodicWave(List<num> real, List<num> imag, [ Map? options ]);` on `BaseAudioContext`.
  PeriodicWave createPeriodicWave(List<num> real, List<num> imag, [ Map? options ]);

  /// Declared by `dart:web_audio`. Use `ScriptProcessorNode createScriptProcessor([ int? bufferSize, int? numberOfInputChannels, int? numberOfOutputChannels ]);` on `BaseAudioContext`.
  ScriptProcessorNode createScriptProcessor([ int? bufferSize, int? numberOfInputChannels, int? numberOfOutputChannels ]);

  /// Declared by `dart:web_audio`. Use `StereoPannerNode createStereoPanner();` on `BaseAudioContext`.
  StereoPannerNode createStereoPanner();

  /// Declared by `dart:web_audio`. Use `WaveShaperNode createWaveShaper();` on `BaseAudioContext`.
  WaveShaperNode createWaveShaper();

  /// Declared by `dart:web_audio`. Use `num? currentTime;` on `BaseAudioContext`.
  num? currentTime;

  /// Declared by `dart:web_audio`. Use `Future<AudioBuffer> decodeAudioData(ByteBuffer audioData, [ DecodeSuccessCallback? successCallback, DecodeErrorCallback? errorCallback ]);` on `BaseAudioContext`.
  Future<AudioBuffer> decodeAudioData(ByteBuffer audioData, [ DecodeSuccessCallback? successCallback, DecodeErrorCallback? errorCallback ]);

  /// Declared by `dart:web_audio`. Use `AudioDestinationNode? destination;` on `BaseAudioContext`.
  AudioDestinationNode? destination;

  /// Declared by `dart:web_audio`. Use `AudioListener? listener;` on `BaseAudioContext`.
  AudioListener? listener;

  /// Declared by `dart:web_audio`. Use `Future resume();` on `BaseAudioContext`.
  Future resume();

  /// Declared by `dart:web_audio`. Use `num? sampleRate;` on `BaseAudioContext`.
  num? sampleRate;

  /// Declared by `dart:web_audio`. Use `String? state;` on `BaseAudioContext`.
  String? state;

}
