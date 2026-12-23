/// Runtime representation of a type.
///
/// Type objects represent types. A type object can be created in several ways:
class Type {

  /// A hash code for the type which is compatible with operator==.
  int hashCode;

  /// Whether `other` is a Type instance representing an equivalent type.
  ///
  /// The language specification dictates which types are considered to be the equivalent. If two types are equivalent, it's guaranteed that they are subtypes of each other, but there are also types which are subtypes of each other, and which are not equivalent (for example `dynamic` and `void`, or `FutureOr<Object>` and `Object`).
  bool operator ==(Object other);

  /// Returns a string which represents the underlying type.
  ///
  /// The string is only intended for providing information to a reader while debugging. There is no guaranteed format, the string value returned for a Type instances is entirely implementation dependent.
  String toString();

}
