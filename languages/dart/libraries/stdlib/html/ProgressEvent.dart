import 'dart:html';

/// Use `ProgressEvent` from `dart:html` as a class type.
class ProgressEvent extends Event {

  /// Declared by `dart:html`. Use `ProgressEvent(String type, [ Map? eventInitDict ]);` on `ProgressEvent`.
  ProgressEvent(String type, [ Map? eventInitDict ]);

  /// Declared by `dart:html`. Use `bool lengthComputable;` on `ProgressEvent`.
  bool lengthComputable;

  /// Declared by `dart:html`. Use `int? loaded;` on `ProgressEvent`.
  int? loaded;

  /// Declared by `dart:html`. Use `int? total;` on `ProgressEvent`.
  int? total;

}
