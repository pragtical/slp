import 'dart:html';

/// Use `SpeechSynthesisEvent` from `dart:html` as a class type.
class SpeechSynthesisEvent extends Event {

  /// Declared by `dart:html`. Use `int? charIndex;` on `SpeechSynthesisEvent`.
  int? charIndex;

  /// Declared by `dart:html`. Use `num? elapsedTime;` on `SpeechSynthesisEvent`.
  num? elapsedTime;

  /// Declared by `dart:html`. Use `String? name;` on `SpeechSynthesisEvent`.
  String? name;

  /// Declared by `dart:html`. Use `SpeechSynthesisUtterance? utterance;` on `SpeechSynthesisEvent`.
  SpeechSynthesisUtterance? utterance;

}
