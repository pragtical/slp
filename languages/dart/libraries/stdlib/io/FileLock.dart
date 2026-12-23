import 'dart:io';

/// Type of lock when requesting a lock on a file.
class FileLock {

  /// Blocking exclusive file lock.
  static const FileLock blockingExclusive;

  /// Blocking shared file lock.
  static const FileLock blockingShared;

  /// Exclusive file lock.
  static const FileLock exclusive;

  /// Shared file lock.
  static const FileLock shared;

}
