import 'dart:html';

/// Use `SpeechRecognition` from `dart:html` as a class type.
class SpeechRecognition extends EventTarget {

  /// Declared by `dart:html`. Use `SpeechRecognition();` on `SpeechRecognition`.
  SpeechRecognition();

  /// Declared by `dart:html`. Use `void abort();` on `SpeechRecognition`.
  void abort();

  /// Static factory designed to expose `audioend` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> audioEndEvent;

  /// Static factory designed to expose `audiostart` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> audioStartEvent;

  /// Declared by `dart:html`. Use `MediaStreamTrack? audioTrack;` on `SpeechRecognition`.
  MediaStreamTrack? audioTrack;

  /// Declared by `dart:html`. Use `bool? continuous;` on `SpeechRecognition`.
  bool? continuous;

  /// Static factory designed to expose `end` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> endEvent;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<SpeechRecognitionError> errorEvent;

  /// Declared by `dart:html`. Use `SpeechGrammarList? grammars;` on `SpeechRecognition`.
  SpeechGrammarList? grammars;

  /// Declared by `dart:html`. Use `bool? interimResults;` on `SpeechRecognition`.
  bool? interimResults;

  /// Declared by `dart:html`. Use `String? lang;` on `SpeechRecognition`.
  String? lang;

  /// Declared by `dart:html`. Use `int? maxAlternatives;` on `SpeechRecognition`.
  int? maxAlternatives;

  /// Static factory designed to expose `nomatch` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<SpeechRecognitionEvent> noMatchEvent;

  /// Stream of `audioend` events handled by this SpeechRecognition.
  Stream<Event> onAudioEnd;

  /// Stream of `audiostart` events handled by this SpeechRecognition.
  Stream<Event> onAudioStart;

  /// Stream of `end` events handled by this SpeechRecognition.
  Stream<Event> onEnd;

  /// Stream of `error` events handled by this SpeechRecognition.
  Stream<SpeechRecognitionError> onError;

  /// Stream of `nomatch` events handled by this SpeechRecognition.
  Stream<SpeechRecognitionEvent> onNoMatch;

  /// Stream of `result` events handled by this SpeechRecognition.
  Stream<SpeechRecognitionEvent> onResult;

  /// Stream of `soundend` events handled by this SpeechRecognition.
  Stream<Event> onSoundEnd;

  /// Stream of `soundstart` events handled by this SpeechRecognition.
  Stream<Event> onSoundStart;

  /// Stream of `speechend` events handled by this SpeechRecognition.
  Stream<Event> onSpeechEnd;

  /// Stream of `speechstart` events handled by this SpeechRecognition.
  Stream<Event> onSpeechStart;

  /// Stream of `start` events handled by this SpeechRecognition.
  Stream<Event> onStart;

  /// Static factory designed to expose `result` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<SpeechRecognitionEvent> resultEvent;

  /// Static factory designed to expose `soundend` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> soundEndEvent;

  /// Static factory designed to expose `soundstart` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> soundStartEvent;

  /// Static factory designed to expose `speechend` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> speechEndEvent;

  /// Static factory designed to expose `speechstart` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> speechStartEvent;

  /// Declared by `dart:html`. Use `void start();` on `SpeechRecognition`.
  void start();

  /// Static factory designed to expose `start` events to event handlers that are not necessarily instances of SpeechRecognition.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> startEvent;

  /// Declared by `dart:html`. Use `void stop();` on `SpeechRecognition`.
  void stop();

  /// Checks if this type is supported on the current platform.
  bool supported;

}
