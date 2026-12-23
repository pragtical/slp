import 'dart:io';

/// A data packet received by a RawDatagramSocket.
class Datagram {

  /// Declared by `dart:io`. Use `Datagram(Uint8List data, InternetAddress address, int port);` on `Datagram`.
  Datagram(Uint8List data, InternetAddress address, int port);

  /// The address of the socket which sends the data.
  InternetAddress address;

  /// The actual bytes of the message.
  Uint8List data;

  /// The port of the socket which sends the data.
  int port;

}
