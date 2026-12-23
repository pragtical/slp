/// Operations declared on `RawRepresentable` by the Swift standard library.
extension RawRepresentable {

  /// Encodes this value into the given encoder, when the type's `RawValue` is `Bool`.
  func encode(to encoder: any Encoder) -> Void

  /// Read the property `RawRepresentable.codingKey` for a value of type `CodingKey`.
  var codingKey: CodingKey

  /// Read the property `RawRepresentable.hashValue` for a value of type `Int`.
  var hashValue: Int

  /// Call `RawRepresentable.hash`.
  func hash(into hasher: inout Hasher) -> Void

}
