/// Operations declared on `AnyKeyPath` by the Swift standard library.
extension AnyKeyPath {

  /// The root type for this key path.
  static var rootType: Any.Type

  /// The value type for this key path.
  static var valueType: Any.Type

  /// Read the property `AnyKeyPath.debugDescription` for a value of type `String`.
  var debugDescription: String

}
