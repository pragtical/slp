import 'dart:io';

/// The result of running a non-interactive process started with Process.run or Process.runSync.
class ProcessResult {

  /// Declared by `dart:io`. Use `ProcessResult(int pid, int exitCode, dynamic stdout, dynamic stderr,);` on `ProcessResult`.
  ProcessResult(int pid, int exitCode, dynamic stdout, dynamic stderr,);

  /// Exit code for the process.
  ///
  /// See Process.exitCode for more information in the exit code value.
  int exitCode;

  /// Process id of the process.
  int pid;

  /// Standard error from the process.
  ///
  /// The value used for the `stderrEncoding` argument to Process.run determines the type. If `null` was used, this value is of type Uint8List otherwise it is of type String.
  dynamic stderr;

  /// Standard output from the process.
  ///
  /// The value used for the `stdoutEncoding` argument to Process.run determines the type. If `null` was used, this value is of type Uint8List otherwise it is of type `String`.
  dynamic stdout;

}
