/// A record value.
///
/// The `Record` class is a supertype of all record types, but is not itself the runtime type of any object instances (it's an abstract class). All objects that implement `Record` has a record type as their runtime type.
class Record {

  /// A hash-code compatible with `==`.
  ///
  /// Since operator== is defined in terms of the `==` operators of the record's field values, the hash code is also computed based on the Object.hashCode of the field values.
  int hashCode;

  /// Checks whether `other` has the same shape and equal fields to this record.
  ///
  /// A record is only equal to another record with the same shape, and then only when the value of every field is equal, occording to its `==`, to the corresponding field value of `other`.
  bool operator ==(Object other);

  /// A `Type` object representing the runtime type of a record.
  ///
  /// The runtime type of a record is defined by the record's shape, the number of positional fields and names of named fields, and the runtime type of each of those fields. (The runtime type of the record does not depend on the `runtimeType` getter of its fields' values, which may have overridden Object.runtimeType.)
  Type runtimeType;

  /// Creates a string-representation of the record.
  ///
  /// The string representation is only intended for debugging, and may differ between development and production. There is no guaranteed format in production mode.
  String toString();

}
