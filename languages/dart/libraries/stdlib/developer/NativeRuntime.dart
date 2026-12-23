import 'dart:developer';

/// Functionality available on the native runtime.
class NativeRuntime {

  /// The build ID for the running application.
  ///
  /// The build ID of an application is a string containing a hexadecimal representation of an arbitrarily sized sequence of bytes. This string can be used to match a specific ahead-of-time compiled version of an application, for example, to determine which debugging artifacts emitted during compilation should be used to translate crash and error reports.
  String? buildId;

  /// Finishes capturing of timeline data started by streamTimelineTo.
  static void stopStreamingTimeline();

  /// Tells runtime to write timeline data using `recorder`.
  ///
  /// Timeline recording is enabled for the whole runtime and not for any specific isolate or isolate group.
  static void streamTimelineTo(TimelineRecorder recorder, { String? path, List<TimelineStream> streams = const [TimelineStream.dart, TimelineStream.gc], bool enableProfiler = false, Duration samplingInterval = const Duration(microseconds: 1000), });

  /// Writes a snapshot of the heap to `filepath`.
  ///
  /// The `filepath` should be a native file path that can be opened for writing. Relative paths will be relative to the current working directory. If the file already exists it will be overwritten.
  static void writeHeapSnapshotToFile(String filepath);

}
