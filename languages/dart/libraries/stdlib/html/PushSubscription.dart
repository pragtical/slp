import 'dart:html';

/// Use `PushSubscription` from `dart:html` as a class type.
class PushSubscription {

  /// Declared by `dart:html`. Use `String? endpoint;` on `PushSubscription`.
  String? endpoint;

  /// Declared by `dart:html`. Use `int? expirationTime;` on `PushSubscription`.
  int? expirationTime;

  /// Declared by `dart:html`. Use `ByteBuffer? getKey(String name);` on `PushSubscription`.
  ByteBuffer? getKey(String name);

  /// Declared by `dart:html`. Use `PushSubscriptionOptions? options;` on `PushSubscription`.
  PushSubscriptionOptions? options;

  /// Declared by `dart:html`. Use `Future<bool> unsubscribe();` on `PushSubscription`.
  Future<bool> unsubscribe();

}
