import 'dart:io';

/// An anonymous pipe that can be used to send data in a single direction i.e. data written to write can be read using read.
///
/// On macOS and Linux (excluding Android), either the read or write portion of the pipe can be transmitted to another process and used for interprocess communication.
class Pipe {

  /// Synchronously creates an anonymous pipe.
  Pipe.createSync();

  /// Declared by `dart:io`. Use `static Future<Pipe> create();` on `Pipe`.
  static Future<Pipe> create();

  /// The read end of the Pipe.
  ReadPipe read;

  /// The write end of the Pipe.
  WritePipe write;

}
