import 'dart:html';

/// Use `PresentationRequest` from `dart:html` as a class type.
class PresentationRequest extends EventTarget {

  /// Declared by `dart:html`. Use `PresentationRequest(dynamic url_OR_urls);` on `PresentationRequest`.
  PresentationRequest(dynamic url_OR_urls);

  /// Declared by `dart:html`. Use `Future<PresentationAvailability> getAvailability();` on `PresentationRequest`.
  Future<PresentationAvailability> getAvailability();

  /// Declared by `dart:html`. Use `Future<PresentationConnection> reconnect(String id);` on `PresentationRequest`.
  Future<PresentationConnection> reconnect(String id);

  /// Declared by `dart:html`. Use `Future<PresentationConnection> start();` on `PresentationRequest`.
  Future<PresentationConnection> start();

}
