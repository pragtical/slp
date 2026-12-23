import 'dart:html';

/// Use `RtcDataChannel` from `dart:html` as a class type.
class RtcDataChannel extends EventTarget {

  /// Declared by `dart:html`. Use `String? binaryType;` on `RtcDataChannel`.
  String? binaryType;

  /// Declared by `dart:html`. Use `int? bufferedAmount;` on `RtcDataChannel`.
  int? bufferedAmount;

  /// Declared by `dart:html`. Use `int? bufferedAmountLowThreshold;` on `RtcDataChannel`.
  int? bufferedAmountLowThreshold;

  /// Declared by `dart:html`. Use `void close();` on `RtcDataChannel`.
  void close();

  /// Static factory designed to expose `close` events to event handlers that are not necessarily instances of RtcDataChannel.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> closeEvent;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of RtcDataChannel.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `int? id;` on `RtcDataChannel`.
  int? id;

  /// Declared by `dart:html`. Use `String? label;` on `RtcDataChannel`.
  String? label;

  /// Declared by `dart:html`. Use `int? maxRetransmitTime;` on `RtcDataChannel`.
  int? maxRetransmitTime;

  /// Declared by `dart:html`. Use `int? maxRetransmits;` on `RtcDataChannel`.
  int? maxRetransmits;

  /// Static factory designed to expose `message` events to event handlers that are not necessarily instances of RtcDataChannel.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<MessageEvent> messageEvent;

  /// Declared by `dart:html`. Use `bool? negotiated;` on `RtcDataChannel`.
  bool? negotiated;

  /// Stream of `close` events handled by this RtcDataChannel.
  Stream<Event> onClose;

  /// Stream of `error` events handled by this RtcDataChannel.
  Stream<Event> onError;

  /// Stream of `message` events handled by this RtcDataChannel.
  Stream<MessageEvent> onMessage;

  /// Stream of `open` events handled by this RtcDataChannel.
  Stream<Event> onOpen;

  /// Static factory designed to expose `open` events to event handlers that are not necessarily instances of RtcDataChannel.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> openEvent;

  /// Declared by `dart:html`. Use `bool? ordered;` on `RtcDataChannel`.
  bool? ordered;

  /// Declared by `dart:html`. Use `String? protocol;` on `RtcDataChannel`.
  String? protocol;

  /// Declared by `dart:html`. Use `String? readyState;` on `RtcDataChannel`.
  String? readyState;

  /// Declared by `dart:html`. Use `bool? reliable;` on `RtcDataChannel`.
  bool? reliable;

  /// Declared by `dart:html`. Use `void send(dynamic data);` on `RtcDataChannel`.
  void send(dynamic data);

  /// Declared by `dart:html`. Use `void sendBlob(Blob data);` on `RtcDataChannel`.
  void sendBlob(Blob data);

  /// Declared by `dart:html`. Use `void sendByteBuffer(ByteBuffer data);` on `RtcDataChannel`.
  void sendByteBuffer(ByteBuffer data);

  /// Declared by `dart:html`. Use `void sendString(String data);` on `RtcDataChannel`.
  void sendString(String data);

  /// Declared by `dart:html`. Use `void sendTypedData(TypedData data);` on `RtcDataChannel`.
  void sendTypedData(TypedData data);

}
