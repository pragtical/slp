/// Error occurring when a collection is modified during iteration.
///
/// Some modifications may be allowed for some collections, so each collection (Iterable or similar collection of values) should declare which operations are allowed during an iteration.
class ConcurrentModificationError extends Error {

  /// Declared by `dart:core`. Use `ConcurrentModificationError([ Object? modifiedObject ]);` on `ConcurrentModificationError`.
  ConcurrentModificationError([ Object? modifiedObject ]);

  /// The object that was modified in an incompatible way.
  Object? modifiedObject;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
