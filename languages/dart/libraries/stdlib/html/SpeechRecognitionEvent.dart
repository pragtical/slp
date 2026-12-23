import 'dart:html';

/// Use `SpeechRecognitionEvent` from `dart:html` as a class type.
class SpeechRecognitionEvent extends Event {

  /// Declared by `dart:html`. Use `SpeechRecognitionEvent(String type, [ Map? initDict ]);` on `SpeechRecognitionEvent`.
  SpeechRecognitionEvent(String type, [ Map? initDict ]);

  /// Declared by `dart:html`. Use `Document? emma;` on `SpeechRecognitionEvent`.
  Document? emma;

  /// Declared by `dart:html`. Use `Document? interpretation;` on `SpeechRecognitionEvent`.
  Document? interpretation;

  /// Declared by `dart:html`. Use `int? resultIndex;` on `SpeechRecognitionEvent`.
  int? resultIndex;

  /// Declared by `dart:html`. Use `List<SpeechRecognitionResult>? results;` on `SpeechRecognitionEvent`.
  List<SpeechRecognitionResult>? results;

}
