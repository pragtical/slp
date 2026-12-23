import 'dart:html';

/// Use `Notification` from `dart:html` as a class type.
class Notification extends EventTarget {

  /// Declared by `dart:html`. Use `Notification(String title, { String? dir, String? body, String? lang, String? tag, String? icon, });` on `Notification`.
  Notification(String title, { String? dir, String? body, String? lang, String? tag, String? icon, });

  /// Declared by `dart:html`. Use `List? actions;` on `Notification`.
  List? actions;

  /// Declared by `dart:html`. Use `String? badge;` on `Notification`.
  String? badge;

  /// Declared by `dart:html`. Use `String? body;` on `Notification`.
  String? body;

  /// Static factory designed to expose `click` events to event handlers that are not necessarily instances of Notification.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> clickEvent;

  /// Declared by `dart:html`. Use `void close();` on `Notification`.
  void close();

  /// Static factory designed to expose `close` events to event handlers that are not necessarily instances of Notification.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> closeEvent;

  /// Declared by `dart:html`. Use `Object? data;` on `Notification`.
  Object? data;

  /// Declared by `dart:html`. Use `String? dir;` on `Notification`.
  String? dir;

  /// Static factory designed to expose `error` events to event handlers that are not necessarily instances of Notification.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> errorEvent;

  /// Declared by `dart:html`. Use `String? icon;` on `Notification`.
  String? icon;

  /// Declared by `dart:html`. Use `String? image;` on `Notification`.
  String? image;

  /// Declared by `dart:html`. Use `String? lang;` on `Notification`.
  String? lang;

  /// Declared by `dart:html`. Use `int? maxActions;` on `Notification`.
  int? maxActions;

  /// Stream of `click` events handled by this Notification.
  Stream<Event> onClick;

  /// Stream of `close` events handled by this Notification.
  Stream<Event> onClose;

  /// Stream of `error` events handled by this Notification.
  Stream<Event> onError;

  /// Stream of `show` events handled by this Notification.
  Stream<Event> onShow;

  /// Declared by `dart:html`. Use `String? permission;` on `Notification`.
  String? permission;

  /// Declared by `dart:html`. Use `bool? renotify;` on `Notification`.
  bool? renotify;

  /// Declared by `dart:html`. Use `static Future<String> requestPermission();` on `Notification`.
  static Future<String> requestPermission();

  /// Declared by `dart:html`. Use `bool? requireInteraction;` on `Notification`.
  bool? requireInteraction;

  /// Static factory designed to expose `show` events to event handlers that are not necessarily instances of Notification.
  ///
  /// See EventStreamProvider for usage information.
  static const EventStreamProvider<Event> showEvent;

  /// Declared by `dart:html`. Use `bool? silent;` on `Notification`.
  bool? silent;

  /// Checks if this type is supported on the current platform.
  bool supported;

  /// Declared by `dart:html`. Use `String? tag;` on `Notification`.
  String? tag;

  /// Declared by `dart:html`. Use `int? timestamp;` on `Notification`.
  int? timestamp;

  /// Declared by `dart:html`. Use `String? title;` on `Notification`.
  String? title;

  /// Declared by `dart:html`. Use `List<int>? vibrate;` on `Notification`.
  List<int>? vibrate;

}
