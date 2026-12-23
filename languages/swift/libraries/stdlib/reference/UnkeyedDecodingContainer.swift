/// Operations declared on `UnkeyedDecodingContainer` by the Swift standard library.
extension UnkeyedDecodingContainer {

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `Bool?`.
  func decodeIfPresent(_ type: Bool.Type) -> Bool?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `String?`.
  func decodeIfPresent(_ type: String.Type) -> String?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `Double?`.
  func decodeIfPresent(_ type: Double.Type) -> Double?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `Float?`.
  func decodeIfPresent(_ type: Float.Type) -> Float?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `Int?`.
  func decodeIfPresent(_ type: Int.Type) -> Int?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `Int8?`.
  func decodeIfPresent(_ type: Int8.Type) -> Int8?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `Int16?`.
  func decodeIfPresent(_ type: Int16.Type) -> Int16?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `Int32?`.
  func decodeIfPresent(_ type: Int32.Type) -> Int32?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `Int64?`.
  func decodeIfPresent(_ type: Int64.Type) -> Int64?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `Int128?`.
  func decodeIfPresent(_ type: Int128.Type) -> Int128?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `UInt?`.
  func decodeIfPresent(_ type: UInt.Type) -> UInt?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `UInt8?`.
  func decodeIfPresent(_ type: UInt8.Type) -> UInt8?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `UInt16?`.
  func decodeIfPresent(_ type: UInt16.Type) -> UInt16?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `UInt32?`.
  func decodeIfPresent(_ type: UInt32.Type) -> UInt32?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `UInt64?`.
  func decodeIfPresent(_ type: UInt64.Type) -> UInt64?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `UInt128?`.
  func decodeIfPresent(_ type: UInt128.Type) -> UInt128?

  /// Call `UnkeyedDecodingContainer.decodeIfPresent` for a value of type `T?`.
  func decodeIfPresent(_ type: T.Type) -> T?

  /// Call `UnkeyedDecodingContainer.decode` for a value of type `Int128`.
  func decode(_ type: Int128.Type) -> Int128

  /// Call `UnkeyedDecodingContainer.decode` for a value of type `UInt128`.
  func decode(_ type: UInt128.Type) -> UInt128

}
