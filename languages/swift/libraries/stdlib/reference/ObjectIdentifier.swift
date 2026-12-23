/// Operations declared on `ObjectIdentifier` by the Swift standard library.
extension ObjectIdentifier {

  /// A textual representation of the identifier, suitable for debugging.
  var debugDescription: String

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

}
