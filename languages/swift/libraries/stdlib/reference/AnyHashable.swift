/// Operations declared on `AnyHashable` by the Swift standard library.
extension AnyHashable {

  /// The value wrapped by this instance.
  var base: Any

  /// Read the property `AnyHashable.hashValue` for a value of type `Int`.
  var hashValue: Int

  /// Call `AnyHashable.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `AnyHashable.description` for a value of type `String`.
  var description: String

  /// Read the property `AnyHashable.debugDescription` for a value of type `String`.
  var debugDescription: String

  /// Read the property `AnyHashable.customMirror` for a value of type `Mirror`.
  var customMirror: Mirror

}
