import 'dart:web_audio';

/// Use `AudioScheduledSourceNode` from `dart:web_audio` as a class type.
class AudioScheduledSourceNode extends AudioNode {

  /// Declared by `dart:web_audio`. Use `static const EventStreamProvider<Event> endedEvent;` on `AudioScheduledSourceNode`.
  static const EventStreamProvider<Event> endedEvent;

  /// Declared by `dart:web_audio`. Use `Stream<Event> onEnded;` on `AudioScheduledSourceNode`.
  Stream<Event> onEnded;

  /// Declared by `dart:web_audio`. Use `void start2([ num? when ]);` on `AudioScheduledSourceNode`.
  void start2([ num? when ]);

  /// Declared by `dart:web_audio`. Use `void stop([ num? when ]);` on `AudioScheduledSourceNode`.
  void stop([ num? when ]);

}
