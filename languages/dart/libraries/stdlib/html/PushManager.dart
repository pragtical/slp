import 'dart:html';

/// Use `PushManager` from `dart:html` as a class type.
class PushManager {

  /// Declared by `dart:html`. Use `Future<PushSubscription> getSubscription();` on `PushManager`.
  Future<PushSubscription> getSubscription();

  /// Declared by `dart:html`. Use `Future permissionState([ Map? options ]);` on `PushManager`.
  Future permissionState([ Map? options ]);

  /// Declared by `dart:html`. Use `Future<PushSubscription> subscribe([ Map? options ]);` on `PushManager`.
  Future<PushSubscription> subscribe([ Map? options ]);

  /// Declared by `dart:html`. Use `List<String>? supportedContentEncodings;` on `PushManager`.
  List<String>? supportedContentEncodings;

}
