import 'dart:html';

/// Use the WebSocket interface to connect to a WebSocket, and to send and receive data on that WebSocket.
///
/// To use a WebSocket in your web app, first create a WebSocket object, passing the WebSocket URL as an argument to the constructor.
class WebSocket extends EventTarget {

  /// Declared by `dart:html`. Use `static const int CLOSED;` on `WebSocket`.
  static const int CLOSED;

  /// Declared by `dart:html`. Use `static const int CLOSING;` on `WebSocket`.
  static const int CLOSING;

  /// Declared by `dart:html`. Use `static const int CONNECTING;` on `WebSocket`.
  static const int CONNECTING;

  /// Declared by `dart:html`. Use `static const int OPEN;` on `WebSocket`.
  static const int OPEN;

  /// Declared by `dart:html`. Use `WebSocket(String url, [ Object? protocols ]);` on `WebSocket`.
  WebSocket(String url, [ Object? protocols ]);

  /// Declared by `dart:html`. Use `String? binaryType;` on `WebSocket`.
  String? binaryType;

  /// Declared by `dart:html`. Use `int? bufferedAmount;` on `WebSocket`.
  int? bufferedAmount;

  /// Declared by `dart:html`. Use `void close([ int? code, String? reason ]);` on `WebSocket`.
  void close([ int? code, String? reason ]);

  /// Static factory designed to expose `close` events to event handlers that are not necessarily instances of WebSocket.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<CloseEvent> closeEvent;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of WebSocket.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `String? extensions;` on `WebSocket`.
  String? extensions;

  /// Static factory designed to expose `message` events to event handlers that are not necessarily instances of WebSocket.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Stream of `close` events handled by this WebSocket.
  Stream<CloseEvent> onClose;

  /// Stream of `error` events handled by this WebSocket.
  Stream<Event> onError;

  /// Stream of `message` events handled by this WebSocket.
  Stream<MessageEvent> onMessage;

  /// Stream of `open` events handled by this WebSocket.
  Stream<Event> onOpen;

  /// Static factory designed to expose `open` events to event handlers that are not necessarily instances of WebSocket.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> openEvent;

  /// Declared by `dart:html`. Use `String? protocol;` on `WebSocket`.
  String? protocol;

  /// Declared by `dart:html`. Use `int readyState;` on `WebSocket`.
  int readyState;

  /// Transmit data to the server over this connection.
  ///
  /// This method accepts data of type Blob, ByteBuffer, String, or TypedData. Named variants sendBlob, sendByteBuffer, sendString, or sendTypedData, in contrast, only accept data of the specified type.
  void send(dynamic data);

  /// Transmit data to the server over this connection.
  ///
  /// This method accepts data of type Blob, ByteBuffer, String, or TypedData. Named variants sendBlob, sendByteBuffer, sendString, or sendTypedData, in contrast, only accept data of the specified type.
  void sendBlob(Blob data);

  /// Transmit data to the server over this connection.
  ///
  /// This method accepts data of type Blob, ByteBuffer, String, or TypedData. Named variants sendBlob, sendByteBuffer, sendString, or sendTypedData, in contrast, only accept data of the specified type.
  void sendByteBuffer(ByteBuffer data);

  /// Transmit data to the server over this connection.
  ///
  /// This method accepts data of type Blob, ByteBuffer, String, or TypedData. Named variants sendBlob, sendByteBuffer, sendString, or sendTypedData, in contrast, only accept data of the specified type.
  void sendString(String data);

  /// Transmit data to the server over this connection.
  ///
  /// This method accepts data of type Blob, ByteBuffer, String, or TypedData. Named variants sendBlob, sendByteBuffer, sendString, or sendTypedData, in contrast, only accept data of the specified type.
  void sendTypedData(TypedData data);

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `String? url;` on `WebSocket`.
  String? url;

}
