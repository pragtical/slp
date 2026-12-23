import 'dart:io';

/// A two-way HTTP communication object for client or server applications.
///
/// The stream exposes the messages received. A text message will be of type `String` and a binary message will be of type `List<int>`.
class WebSocket implements Stream, StreamSink {

  /// Creates a WebSocket from an already-upgraded socket.
  ///
  /// The initial WebSocket handshake must have occurred prior to this call. A WebSocket client can automatically perform the handshake using WebSocket.connect, while a server can do so using WebSocketTransformer.upgrade. To manually upgrade an HttpRequest, HttpResponse.detachSocket may be called.
  WebSocket.fromUpgradedSocket(Socket socket, { String? protocol, bool? serverSide, CompressionOptions compression = CompressionOptions.compressionDefault, int maxPayloadLength = _kDefaultWebSocketMaxPayloadLength, });

  /// Declared by `dart:io`. Use `WebSocket();` on `WebSocket`.
  WebSocket();

  /// Sends data on the WebSocket connection. The data in `data` must be either a `String`, or a `List<int>` holding bytes.
  void add(dynamic data);

  /// Reports an error on this WebSocket.
  ///
  /// This does not send an error event to the remote peer. WebSocket connections only transmit text and binary data frames.
  void addError(Object error, [ StackTrace? stackTrace ]);

  /// Sends data from a stream on WebSocket connection. Each data event from `stream` will be send as a single WebSocket frame. The data from `stream` must be either `String`s, or `List<int>`s holding bytes.
  Future addStream(Stream stream);

  /// Sends a text message with the text represented by `bytes`.
  ///
  /// The `bytes` should be valid UTF-8 encoded Unicode characters. If they are not, the receiving end will close the connection.
  void addUtf8Text(List<int> bytes);

  /// Closes the WebSocket connection. Set the optional `code` and `reason` arguments to send close information to the remote peer. If they are omitted, the peer will see WebSocketStatus.noStatusReceived code with no reason.
  Future close([ int? code, String? reason ]);

  /// The close code set when the WebSocket connection is closed. If there is no close code available this property will be `null`
  int? closeCode;

  /// The close reason set when the WebSocket connection is closed. If there is no close reason available this property will be `null`
  String? closeReason;

  /// Declared by `dart:io`. Use `static const int closed;` on `WebSocket`.
  static const int closed;

  /// Declared by `dart:io`. Use `static const int closing;` on `WebSocket`.
  static const int closing;

  /// Create a new WebSocket connection. The URL supplied in `url` must use the scheme `ws` or `wss`.
  ///
  /// The `protocols` argument is specifying the subprotocols the client is willing to speak.
  static Future<WebSocket> connect(String url, { Iterable<String>? protocols, Map<String, dynamic>? headers, CompressionOptions compression = CompressionOptions.compressionDefault, HttpClient? customClient, int maxPayloadLength = _kDefaultWebSocketMaxPayloadLength, });

  /// Possible states of the connection.
  static const int connecting;

  /// The extensions property is initially the empty string. After the WebSocket connection is established this string reflects the extensions used by the server.
  String extensions;

  /// Declared by `dart:io`. Use `static const int open;` on `WebSocket`.
  static const int open;

  /// The interval between ping signals.
  ///
  /// A ping message is sent every pingInterval, starting at the first pingInterval after a new value has been assigned or a pong message has been received. If a ping message is not answered by a pong message from the peer, the `WebSocket` is assumed disconnected and the connection is closed with a WebSocketStatus.goingAway close code. When a ping signal is sent, the pong message must be received within pingInterval.
  Duration? pingInterval;

  /// The protocol property is initially the empty string. After the WebSocket connection is established the value is the subprotocol selected by the server. If no subprotocol is negotiated the value will remain `null`.
  String? protocol;

  /// Returns the current state of the connection.
  int readyState;

  /// Gets the user agent used for WebSocket connections.
  String? userAgent;

}
