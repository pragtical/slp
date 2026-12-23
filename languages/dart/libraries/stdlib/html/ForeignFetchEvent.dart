import 'dart:html';

/// Use `ForeignFetchEvent` from `dart:html` as a class type.
class ForeignFetchEvent extends ExtendableEvent {

  /// Declared by `dart:html`. Use `ForeignFetchEvent(String type, Map eventInitDict);` on `ForeignFetchEvent`.
  ForeignFetchEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `String? origin;` on `ForeignFetchEvent`.
  String? origin;

  /// Declared by `dart:html`. Use `_Request? request;` on `ForeignFetchEvent`.
  _Request? request;

  /// Declared by `dart:html`. Use `void respondWith(Future r);` on `ForeignFetchEvent`.
  void respondWith(Future r);

}
