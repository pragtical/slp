import 'dart:html';

/// Use `SpeechSynthesis` from `dart:html` as a class type.
class SpeechSynthesis extends EventTarget {

  /// Declared by `dart:html`. Use `void cancel();` on `SpeechSynthesis`.
  void cancel();

  /// Declared by `dart:html`. Use `List<SpeechSynthesisVoice> getVoices();` on `SpeechSynthesis`.
  List<SpeechSynthesisVoice> getVoices();

  /// Declared by `dart:html`. Use `void pause();` on `SpeechSynthesis`.
  void pause();

  /// Declared by `dart:html`. Use `bool? paused;` on `SpeechSynthesis`.
  bool? paused;

  /// Declared by `dart:html`. Use `bool? pending;` on `SpeechSynthesis`.
  bool? pending;

  /// Declared by `dart:html`. Use `void resume();` on `SpeechSynthesis`.
  void resume();

  /// Declared by `dart:html`. Use `void speak(SpeechSynthesisUtterance utterance);` on `SpeechSynthesis`.
  void speak(SpeechSynthesisUtterance utterance);

  /// Declared by `dart:html`. Use `bool? speaking;` on `SpeechSynthesis`.
  bool? speaking;

}
