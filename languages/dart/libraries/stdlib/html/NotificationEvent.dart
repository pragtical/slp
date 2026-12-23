import 'dart:html';

/// Use `NotificationEvent` from `dart:html` as a class type.
class NotificationEvent extends ExtendableEvent {

  /// Declared by `dart:html`. Use `NotificationEvent(String type, Map eventInitDict);` on `NotificationEvent`.
  NotificationEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `String? action;` on `NotificationEvent`.
  String? action;

  /// Declared by `dart:html`. Use `Notification? notification;` on `NotificationEvent`.
  Notification? notification;

  /// Declared by `dart:html`. Use `String? reply;` on `NotificationEvent`.
  String? reply;

}
