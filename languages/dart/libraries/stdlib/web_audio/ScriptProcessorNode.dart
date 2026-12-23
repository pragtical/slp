import 'dart:web_audio';

/// Use `ScriptProcessorNode` from `dart:web_audio` as a class type.
class ScriptProcessorNode extends AudioNode {

  /// Static factory designed to expose `audioprocess` events to event handlers that are not necessarily instances of ScriptProcessorNode.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<AudioProcessingEvent> audioProcessEvent;

  /// Declared by `dart:web_audio`. Use `int? bufferSize;` on `ScriptProcessorNode`.
  int? bufferSize;

  /// Get a Stream that fires events when AudioProcessingEvents occur. This particular stream is special in that it only allows one listener to a given stream. Converting the returned Stream.asBroadcastStream will likely ruin the soft-real-time properties which these events are fired and can be processed.
  Stream<AudioProcessingEvent> onAudioProcess;

  /// Declared by `dart:web_audio`. Use `void setEventListener(EventListener eventListener);` on `ScriptProcessorNode`.
  void setEventListener(EventListener eventListener);

}
