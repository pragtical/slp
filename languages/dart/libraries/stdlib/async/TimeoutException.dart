import 'dart:async';

/// Thrown when a scheduled timeout happens while waiting for an async result.
class TimeoutException implements Exception {

  /// Declared by `dart:async`. Use `TimeoutException(String? message, [ Duration? duration ]);` on `TimeoutException`.
  TimeoutException(String? message, [ Duration? duration ]);

  /// The duration that was exceeded.
  Duration? duration;

  /// Description of the cause of the timeout.
  String? message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
