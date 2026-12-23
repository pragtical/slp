import 'dart:html';

/// Use `MediaSession` from `dart:html` as a class type.
class MediaSession {

  /// Declared by `dart:html`. Use `MediaMetadata? metadata;` on `MediaSession`.
  MediaMetadata? metadata;

  /// Declared by `dart:html`. Use `String? playbackState;` on `MediaSession`.
  String? playbackState;

  /// Declared by `dart:html`. Use `void setActionHandler(String action, MediaSessionActionHandler? handler);` on `MediaSession`.
  void setActionHandler(String action, MediaSessionActionHandler? handler);

}
