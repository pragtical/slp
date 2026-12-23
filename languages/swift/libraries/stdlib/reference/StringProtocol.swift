/// Operations declared on `StringProtocol` by the Swift standard library.
extension StringProtocol {

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// Returns a Boolean value indicating whether the string begins with the specified prefix.
  func hasPrefix(_ prefix: Prefix) -> Bool

  /// Returns a Boolean value indicating whether the string ends with the specified suffix.
  func hasSuffix(_ suffix: Suffix) -> Bool

}
