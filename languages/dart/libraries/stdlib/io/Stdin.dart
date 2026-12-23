import 'dart:io';

/// The standard input stream of the process.
///
/// Allows both synchronous and asynchronous reads from the standard input stream.
class Stdin extends int implements Stream {

  /// Whether echo mode is enabled on stdin.
  ///
  /// If disabled, input from the console will not be echoed.
  bool echoMode;

  /// Whether echo newline mode is enabled on stdin.
  ///
  /// If enabled, newlines from the terminal will be echoed even if the regular echoMode is disabled. This mode may require `lineMode` to be turned on to have an effect.
  ///
  /// Available since Dart 2.18.
  bool echoNewlineMode;

  /// Whether there is a terminal attached to stdin.
  bool hasTerminal;

  /// Whether line mode is enabled on stdin.
  ///
  /// If enabled, characters are delayed until a newline character is entered. If disabled, characters will be available as typed.
  bool lineMode;

  /// Adds a subscription to this stream.
  ///
  /// Returns a StreamSubscription which handles events from this stream using the provided `onData`, `onError` and `onDone` handlers. The handlers can be changed on the subscription, but they start out as the provided functions.
  StreamSubscription<List<int>> listen(void onData( List<int> event )?, { Function? onError, void onDone()?, bool? cancelOnError, });

  /// Synchronously reads a byte from stdin.
  ///
  /// This call will block until a byte is available.
  int readByteSync();

  /// Reads a line from stdin.
  ///
  /// Blocks until a full line is available.
  String? readLineSync({ Encoding encoding = systemEncoding, bool retainNewlines = false, });

  /// Whether connected to a terminal that supports ANSI escape sequences.
  ///
  /// Not all terminals are recognized, and not all recognized terminals can report whether they support ANSI escape sequences, so this value is a best-effort attempt at detecting the support.
  bool supportsAnsiEscapes;

}
