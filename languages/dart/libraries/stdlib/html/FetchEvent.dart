import 'dart:html';

/// Use `FetchEvent` from `dart:html` as a class type.
class FetchEvent extends ExtendableEvent {

  /// Declared by `dart:html`. Use `FetchEvent(String type, Map eventInitDict);` on `FetchEvent`.
  FetchEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `String? clientId;` on `FetchEvent`.
  String? clientId;

  /// Declared by `dart:html`. Use `bool? isReload;` on `FetchEvent`.
  bool? isReload;

  /// Declared by `dart:html`. Use `Future preloadResponse;` on `FetchEvent`.
  Future preloadResponse;

  /// Declared by `dart:html`. Use `_Request? request;` on `FetchEvent`.
  _Request? request;

  /// Declared by `dart:html`. Use `void respondWith(Future r);` on `FetchEvent`.
  void respondWith(Future r);

}
