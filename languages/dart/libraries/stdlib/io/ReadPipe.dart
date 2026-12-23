import 'dart:io';

/// The "read" end of an Pipe created by Pipe.create.
///
/// The read stream will continue to listen until the "write" end of the pipe (i.e. Pipe.write) is closed.
class ReadPipe implements Stream {

}
