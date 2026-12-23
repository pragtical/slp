/// The base class for all Dart objects except `null`.
///
/// Because `Object` is a root of the non-nullable Dart class hierarchy, every other non-`Null` Dart class is a subclass of `Object`.
class Object {

  /// Creates a new Object instance.
  ///
  /// Object instances have no meaningful state, and are only useful through their identity. An Object instance is equal to itself only.
  Object();

  /// Creates a combined hash code for a number of objects.
  ///
  /// The hash code is computed for all arguments that are actually supplied, even if they are `null`, by numerically combining the Object.hashCode of each argument.
  ///
  /// Available since Dart 2.14.
  static int hash(Object? object1, Object? object2, [ Object? object3 = sentinelValue, Object? object4 = sentinelValue, Object? object5 = sentinelValue, Object? object6 = sentinelValue, Object? object7 = sentinelValue, Object? object8 = sentinelValue, Object? object9 = sentinelValue, Object? object10 = sentinelValue, Object? object11 = sentinelValue, Object? object12 = sentinelValue, Object? object13 = sentinelValue, Object? object14 = sentinelValue, Object? object15 = sentinelValue, Object? object16 = sentinelValue, Object? object17 = sentinelValue, Object? object18 = sentinelValue, Object? object19 = sentinelValue, Object? object20 = sentinelValue, ]);

  /// Creates a combined hash code for a sequence of objects.
  ///
  /// The hash code is computed for elements in `objects`, even if they are `null`, by numerically combining the Object.hashCode of each element in iteration order.
  ///
  /// Available since Dart 2.14.
  static int hashAll(Iterable<Object?> objects);

  /// Creates a combined hash code for a collection of objects.
  ///
  /// The hash code is computed for elements in `objects`, even if they are `null`, by numerically combining the Object.hashCode of each element in an order independent way.
  ///
  /// Available since Dart 2.14.
  static int hashAllUnordered(Iterable<Object?> objects);

  /// The hash code for this object.
  ///
  /// A hash code is a single integer which represents the state of the object that affects operator == comparisons.
  int hashCode;

  /// Invoked when a nonexistent method or property is accessed.
  ///
  /// A dynamic member invocation can attempt to call a member which doesn't exist on the receiving object. Example:
  dynamic noSuchMethod(Invocation invocation);

  /// The equality operator.
  ///
  /// The default behavior for all Objects is to return true if and only if this object and `other` are the same object.
  bool operator ==(Object other);

  /// A representation of the runtime type of the object.
  Type runtimeType;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
