import 'dart:html';

/// Use `SpeechSynthesisUtterance` from `dart:html` as a class type.
class SpeechSynthesisUtterance extends EventTarget {

  /// Declared by `dart:html`. Use `SpeechSynthesisUtterance([ String? text ]);` on `SpeechSynthesisUtterance`.
  SpeechSynthesisUtterance([ String? text ]);

  /// Static factory designed to expose `boundary` events to event handlers that are not necessarily instances of SpeechSynthesisUtterance.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<SpeechSynthesisEvent> boundaryEvent;

  /// Static factory designed to expose `end` events to event handlers that are not necessarily instances of SpeechSynthesisUtterance.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<SpeechSynthesisEvent> endEvent;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of SpeechSynthesisUtterance.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `String? lang;` on `SpeechSynthesisUtterance`.
  String? lang;

  /// Static factory designed to expose `mark` events to event handlers that are not necessarily instances of SpeechSynthesisUtterance.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<SpeechSynthesisEvent> markEvent;

  /// Stream of `boundary` events handled by this SpeechSynthesisUtterance.
  Stream<SpeechSynthesisEvent> onBoundary;

  /// Stream of `end` events handled by this SpeechSynthesisUtterance.
  Stream<SpeechSynthesisEvent> onEnd;

  /// Stream of `error` events handled by this SpeechSynthesisUtterance.
  Stream<Event> onError;

  /// Stream of `mark` events handled by this SpeechSynthesisUtterance.
  Stream<SpeechSynthesisEvent> onMark;

  /// Stream of `pause` events handled by this SpeechSynthesisUtterance.
  Stream<Event> onPause;

  /// Stream of `resume` events handled by this SpeechSynthesisUtterance.
  Stream<SpeechSynthesisEvent> onResume;

  /// Stream of `start` events handled by this SpeechSynthesisUtterance.
  Stream<SpeechSynthesisEvent> onStart;

  /// Static factory designed to expose `pause` events to event handlers that are not necessarily instances of SpeechSynthesisUtterance.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> pauseEvent;

  /// Declared by `dart:html`. Use `num? pitch;` on `SpeechSynthesisUtterance`.
  num? pitch;

  /// Declared by `dart:html`. Use `num? rate;` on `SpeechSynthesisUtterance`.
  num? rate;

  /// Static factory designed to expose `resume` events to event handlers that are not necessarily instances of SpeechSynthesisUtterance.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<SpeechSynthesisEvent> resumeEvent;

  /// Static factory designed to expose `start` events to event handlers that are not necessarily instances of SpeechSynthesisUtterance.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<SpeechSynthesisEvent> startEvent;

  /// Declared by `dart:html`. Use `String? text;` on `SpeechSynthesisUtterance`.
  String? text;

  /// Declared by `dart:html`. Use `SpeechSynthesisVoice? voice;` on `SpeechSynthesisUtterance`.
  SpeechSynthesisVoice? voice;

  /// Declared by `dart:html`. Use `num? volume;` on `SpeechSynthesisUtterance`.
  num? volume;

}
