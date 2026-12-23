import 'dart:io';

/// A wrapper around OS resource handle so it can be passed via Socket as part of SocketMessage.
class ResourceHandle {

  /// Creates wrapper around opened file.
  ResourceHandle.fromFile(RandomAccessFile file);

  /// Creates wrapper around opened raw datagram socket.
  ResourceHandle.fromRawDatagramSocket(RawDatagramSocket socket);

  /// Creates wrapper around opened raw socket.
  ResourceHandle.fromRawSocket(RawSocket socket);

  /// Declared by `dart:io`. Use `ResourceHandle.fromReadPipe(ReadPipe pipe);` on `ResourceHandle`.
  ResourceHandle.fromReadPipe(ReadPipe pipe);

  /// Creates wrapper around opened socket.
  ResourceHandle.fromSocket(Socket socket);

  /// Creates wrapper around current stdin.
  ResourceHandle.fromStdin(Stdin stdin);

  /// Creates wrapper around current stdout.
  ResourceHandle.fromStdout(Stdout stdout);

  /// Declared by `dart:io`. Use `ResourceHandle.fromWritePipe(WritePipe pipe);` on `ResourceHandle`.
  ResourceHandle.fromWritePipe(WritePipe pipe);

  /// Extracts opened file from resource handle.
  ///
  /// This can also be used when receiving stdin and stdout handles and read and write pipes.
  RandomAccessFile toFile();

  /// Extracts opened raw datagram socket from resource handle.
  ///
  /// Since the ResourceHandle represents a single OS resource, none of toFile, toSocket, toRawSocket, or toRawDatagramSocket, toReadPipe, toWritePipe, can be called after a call to this method.
  RawDatagramSocket toRawDatagramSocket();

  /// Extracts opened raw socket from resource handle.
  ///
  /// Since the ResourceHandle represents a single OS resource, none of toFile, toSocket, toRawSocket, or toRawDatagramSocket, toReadPipe, toWritePipe, can be called after a call to this method.
  RawSocket toRawSocket();

  /// Extracts a read pipe from resource handle.
  ///
  /// Since the ResourceHandle represents a single OS resource, none of toFile, toSocket, toRawSocket, or toRawDatagramSocket, toReadPipe, toWritePipe, can be called after a call to this method.
  ReadPipe toReadPipe();

  /// Extracts opened socket from resource handle.
  ///
  /// Since the ResourceHandle represents a single OS resource, none of toFile, toSocket, toRawSocket, or toRawDatagramSocket, toReadPipe, toWritePipe, can be called after a call to this method. If this resource handle is not a socket handle, the behavior of the returned Socket is completely unspecified. Be very careful to avoid using a handle incorrectly.
  Socket toSocket();

  /// Extracts a write pipe from resource handle.
  ///
  /// Since the ResourceHandle represents a single OS resource, none of toFile, toSocket, toRawSocket, or toRawDatagramSocket, toReadPipe, toWritePipe, can be called after a call to this method.
  WritePipe toWritePipe();

}
