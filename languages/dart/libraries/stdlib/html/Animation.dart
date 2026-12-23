import 'dart:html';

/// Use `Animation` from `dart:html` as a class type.
class Animation extends EventTarget {

  /// Declared by `dart:html`. Use `Animation([ AnimationEffectReadOnly? effect, AnimationTimeline? timeline ]);` on `Animation`.
  Animation([ AnimationEffectReadOnly? effect, AnimationTimeline? timeline ]);

  /// Declared by `dart:html`. Use `void cancel();` on `Animation`.
  void cancel();

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> cancelEvent;` on `Animation`.
  static const EventStreamProvider<Event> cancelEvent;

  /// Declared by `dart:html`. Use `num? currentTime;` on `Animation`.
  num? currentTime;

  /// Declared by `dart:html`. Use `AnimationEffectReadOnly? effect;` on `Animation`.
  AnimationEffectReadOnly? effect;

  /// Declared by `dart:html`. Use `void finish();` on `Animation`.
  void finish();

  /// Declared by `dart:html`. Use `static const EventStreamProvider<Event> finishEvent;` on `Animation`.
  static const EventStreamProvider<Event> finishEvent;

  /// Declared by `dart:html`. Use `Future<Animation> finished;` on `Animation`.
  Future<Animation> finished;

  /// Declared by `dart:html`. Use `String? id;` on `Animation`.
  String? id;

  /// Declared by `dart:html`. Use `Stream<Event> onCancel;` on `Animation`.
  Stream<Event> onCancel;

  /// Declared by `dart:html`. Use `Stream<Event> onFinish;` on `Animation`.
  Stream<Event> onFinish;

  /// Declared by `dart:html`. Use `void pause();` on `Animation`.
  void pause();

  /// Declared by `dart:html`. Use `void play();` on `Animation`.
  void play();

  /// Declared by `dart:html`. Use `String? playState;` on `Animation`.
  String? playState;

  /// Declared by `dart:html`. Use `num? playbackRate;` on `Animation`.
  num? playbackRate;

  /// Declared by `dart:html`. Use `Future<Animation> ready;` on `Animation`.
  Future<Animation> ready;

  /// Declared by `dart:html`. Use `void reverse();` on `Animation`.
  void reverse();

  /// Declared by `dart:html`. Use `num? startTime;` on `Animation`.
  num? startTime;

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `AnimationTimeline? timeline;` on `Animation`.
  AnimationTimeline? timeline;

}
