import 'dart:html';

/// Use `PromiseRejectionEvent` from `dart:html` as a class type.
class PromiseRejectionEvent extends Event {

  /// Declared by `dart:html`. Use `PromiseRejectionEvent(String type, Map eventInitDict);` on `PromiseRejectionEvent`.
  PromiseRejectionEvent(String type, Map eventInitDict);

  /// Declared by `dart:html`. Use `Future promise;` on `PromiseRejectionEvent`.
  Future promise;

  /// Declared by `dart:html`. Use `Object? reason;` on `PromiseRejectionEvent`.
  Object? reason;

}
