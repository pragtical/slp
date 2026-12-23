/// File, socket, HTTP, and other I/O support for non-web applications.
///
/// Important: Browser-based apps can't use this library. Only the following can import and use the dart:io library:
library io;

import 'dart:io';

/// Declared by `dart:io`. Use `typedef BadCertificateCallback = bool Function(X509Certificate cr, String host, int port);`.
typedef BadCertificateCallback = bool Function(X509Certificate cr, String host, int port);

/// Exit the Dart VM process immediately with the given exit code.
///
/// This does not wait for any asynchronous operations to terminate nor execute `finally` blocks. Using exit is therefore very likely to lose data.
Never exit(int code);

/// Get the global exit code for the Dart VM.
///
/// The exit code is global for the Dart VM and the last assignment to exitCode from any isolate determines the exit code of the Dart VM on normal termination.
int exitCode;

/// An instance of the default implementation of the GZipCodec.
const GZipCodec gzip;

/// Returns the PID of the current process.
int pid;

/// Sleep for the duration specified in `duration`.
///
/// Use this with care, as no asynchronous operations can be processed in a isolate while it is blocked in a sleep call.
void sleep(Duration duration);

/// The standard output stream of errors written by this program.
///
/// The `addError` API is inherited from `StreamSink` and calling it will result in an unhandled asynchronous error unless there is an error handler on `done`.
Stdout stderr;

/// The standard input stream of data read by this program.
Stdin stdin;

/// Whether a stream is attached to a file, pipe, terminal, or something else.
StdioType stdioType(dynamic object);

/// The standard output stream of data written by this program.
///
/// The `addError` API is inherited from `StreamSink` and calling it will result in an unhandled asynchronous error unless there is an error handler on `done`.
Stdout stdout;

/// The current system encoding.
///
/// This is used for converting from bytes to and from Strings when communicating on stdin, stdout and stderr.
const SystemEncoding systemEncoding;

/// An instance of the default implementation of the ZLibCodec.
const ZLibCodec zlib;
