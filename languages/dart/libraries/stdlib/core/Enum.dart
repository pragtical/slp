/// An enumerated value.
///
/// This class is implemented by all types and values introduced using an `enum` declaration. Non-platform classes cannot extend or mix in this class. Concrete classes cannot implement the interface.
///
/// Available since Dart 2.14.
class Enum {

  /// Compares two enum values by their index.
  ///
  /// A generic Comparator function for enum types which orders enum values by their index value, which corresponds to the source order of the enum element declarations in the `enum` declaration.
  ///
  /// Available since Dart 2.15.
  static int compareByIndex<T extends Enum>(T value1, T value2);

  /// Compares enum values by name.
  ///
  /// The EnumName.name of an enum value is a string representing the source name used to declare that enum value.
  ///
  /// Available since Dart 2.15.
  static int compareByName<T extends Enum>(T value1, T value2);

  /// A numeric identifier for the enumerated value.
  ///
  /// The values of a single enumeration are numbered consecutively from zero to one less than the number of values. This is also the index of the value in the enumerated type's static `values` list.
  int index;

}
