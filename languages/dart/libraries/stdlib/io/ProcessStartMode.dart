import 'dart:io';

/// Modes for running a new process.
class ProcessStartMode {

  /// Detached child process with no open communication channel.
  static const ProcessStartMode detached;

  /// Detached child process with stdin, stdout and stderr still open for communication with the child.
  static const ProcessStartMode detachedWithStdio;

  /// Stdio handles are inherited by the child process.
  static const ProcessStartMode inheritStdio;

  /// Normal child process.
  static const ProcessStartMode normal;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:io`. Use `List<ProcessStartMode> values;` on `ProcessStartMode`.
  List<ProcessStartMode> values;

}
