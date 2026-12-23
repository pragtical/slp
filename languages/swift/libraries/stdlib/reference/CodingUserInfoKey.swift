/// Operations declared on `CodingUserInfoKey` by the Swift standard library.
extension CodingUserInfoKey {

  /// The key's hash value.
  var hashValue: Int

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

}
