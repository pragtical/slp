import 'dart:io';

/// Base event class emitted by FileSystemEntity.watch.
class FileSystemEvent {

  /// Bitfield for FileSystemEntity.watch, for enabling all of create, modify, delete and move.
  static const int all;

  /// Bitfield for FileSystemEntity.watch, to enable FileSystemCreateEvents.
  static const int create;

  /// Bitfield for FileSystemEntity.watch, to enable FileSystemDeleteEvents.
  static const int delete;

  /// Whether the event target is a directory.
  ///
  /// The value will always be `false` for FileSystemDeleteEvent.
  bool isDirectory;

  /// Bitfield for FileSystemEntity.watch, to enable FileSystemModifyEvents.
  static const int modify;

  /// Bitfield for FileSystemEntity.watch, to enable FileSystemMoveEvents.
  static const int move;

  /// The path that triggered the event.
  ///
  /// Depending on the platform and the FileSystemEntity, the path may be relative.
  String path;

  /// The type of event. See FileSystemEvent for a list of events.
  int type;

}
