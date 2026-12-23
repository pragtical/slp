import 'dart:js_interop';

/// Exception for when a JSPromise that is converted via JSPromiseToFuture.toDart is rejected with a `null` or `undefined` value.
///
/// This is public to allow users to catch when the promise is rejected with `null` or `undefined` versus some other value.
class NullRejectionException implements Exception {

  /// Declared by `dart:js_interop`. Use `NullRejectionException(bool isUndefined);` on `NullRejectionException`.
  NullRejectionException(bool isUndefined);

  /// Declared by `dart:js_interop`. Use `bool isUndefined;` on `NullRejectionException`.
  bool isUndefined;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
