import 'dart:convert';

/// Reports that an object could not be stringified due to cyclic references.
///
/// An object that references itself cannot be serialized by JsonCodec.encode/JsonEncoder.convert. When the cycle is detected, a JsonCyclicError is thrown.
class JsonCyclicError extends JsonUnsupportedObjectError {

  /// The first object that was detected as part of a cycle.
  JsonCyclicError(Object? object);

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
