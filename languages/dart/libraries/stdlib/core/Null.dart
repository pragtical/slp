/// The reserved word `null` denotes an object that is the sole instance of this class.
///
/// The `Null` class is the only class which does not implement `Object`. It is a compile-time error for a class to attempt to extend or implement Null.
class Null {

  /// The hash code for this object.
  ///
  /// A hash code is a single integer which represents the state of the object that affects operator == comparisons.
  int hashCode;

  /// Returns the string `"null"`.
  String toString();

}
