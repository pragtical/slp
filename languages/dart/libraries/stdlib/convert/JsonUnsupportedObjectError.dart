import 'dart:convert';

/// Error thrown by JSON serialization if an object cannot be serialized.
///
/// The unsupportedObject field holds that object that failed to be serialized.
class JsonUnsupportedObjectError extends Error {

  /// Declared by `dart:convert`. Use `JsonUnsupportedObjectError(Object? unsupportedObject, { Object? cause, String? partialResult, });` on `JsonUnsupportedObjectError`.
  JsonUnsupportedObjectError(Object? unsupportedObject, { Object? cause, String? partialResult, });

  /// The exception thrown when trying to convert the object.
  Object? cause;

  /// The partial result of the conversion, up until the error happened.
  ///
  /// May be null.
  String? partialResult;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// The object that could not be serialized.
  Object? unsupportedObject;

}
