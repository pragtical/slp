import 'dart:html';

/// Use `BeforeInstallPromptEvent` from `dart:html` as a class type.
class BeforeInstallPromptEvent extends Event {

  /// Declared by `dart:html`. Use `BeforeInstallPromptEvent(String type, [ Map? eventInitDict ]);` on `BeforeInstallPromptEvent`.
  BeforeInstallPromptEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `List<String>? platforms;` on `BeforeInstallPromptEvent`.
  List<String>? platforms;

  /// Declared by `dart:html`. Use `Future prompt();` on `BeforeInstallPromptEvent`.
  Future prompt();

  /// Declared by `dart:html`. Use `Future<Map<String, dynamic>?> userChoice;` on `BeforeInstallPromptEvent`.
  Future<Map<String, dynamic>?> userChoice;

}
