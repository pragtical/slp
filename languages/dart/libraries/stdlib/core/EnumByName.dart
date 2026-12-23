/// Access enum values by name.
///
/// Extensions on a collection of enum values, intended for use on the `values` list of an enum type, which allows looking up a value by its name.
///
/// Available since Dart 2.15.
extension EnumByName {

  /// Creates a map from the names of enum values to the values.
  ///
  /// The collection that this method is called on is expected to have enums with distinct names, like the `values` list of an enum class. Only one value for each name can occur in the created map, so if two or more enum values have the same name (either being the same value, or being values of different enum type), at most one of them will be represented in the returned map.
  Map<String, T> asNameMap();

  /// Finds the enum value in this list with name `name`.
  ///
  /// Goes through this collection looking for an enum with name `name`, as reported by EnumName.name. Returns the first value with the given name. Such a value must be found.
  T byName(String name);

}
