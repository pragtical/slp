/// Operations declared on `OpaquePointer` by the Swift standard library.
extension OpaquePointer {

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// A textual representation of the pointer, suitable for debugging.
  var debugDescription: String

}
