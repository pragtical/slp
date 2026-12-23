import 'dart:html';

/// Use `ClipboardEvent` from `dart:html` as a class type.
class ClipboardEvent extends Event {

  /// Declared by `dart:html`. Use `ClipboardEvent(String type, [ Map? eventInitDict ]);` on `ClipboardEvent`.
  ClipboardEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `DataTransfer? clipboardData;` on `ClipboardEvent`.
  DataTransfer? clipboardData;

}
