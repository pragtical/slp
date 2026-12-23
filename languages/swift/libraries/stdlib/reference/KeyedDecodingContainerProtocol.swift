/// Operations declared on `KeyedDecodingContainerProtocol` by the Swift standard library.
extension KeyedDecodingContainerProtocol {

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `Bool?`.
  func decodeIfPresent(_ type: Bool.Type, forKey key: Key) -> Bool?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `String?`.
  func decodeIfPresent(_ type: String.Type, forKey key: Key) -> String?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `Double?`.
  func decodeIfPresent(_ type: Double.Type, forKey key: Key) -> Double?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `Float?`.
  func decodeIfPresent(_ type: Float.Type, forKey key: Key) -> Float?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `Int?`.
  func decodeIfPresent(_ type: Int.Type, forKey key: Key) -> Int?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `Int8?`.
  func decodeIfPresent(_ type: Int8.Type, forKey key: Key) -> Int8?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `Int16?`.
  func decodeIfPresent(_ type: Int16.Type, forKey key: Key) -> Int16?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `Int32?`.
  func decodeIfPresent(_ type: Int32.Type, forKey key: Key) -> Int32?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `Int64?`.
  func decodeIfPresent(_ type: Int64.Type, forKey key: Key) -> Int64?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `Int128?`.
  func decodeIfPresent(_ type: Int128.Type, forKey key: Key) -> Int128?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `UInt?`.
  func decodeIfPresent(_ type: UInt.Type, forKey key: Key) -> UInt?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `UInt8?`.
  func decodeIfPresent(_ type: UInt8.Type, forKey key: Key) -> UInt8?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `UInt16?`.
  func decodeIfPresent(_ type: UInt16.Type, forKey key: Key) -> UInt16?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `UInt32?`.
  func decodeIfPresent(_ type: UInt32.Type, forKey key: Key) -> UInt32?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `UInt64?`.
  func decodeIfPresent(_ type: UInt64.Type, forKey key: Key) -> UInt64?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `UInt128?`.
  func decodeIfPresent(_ type: UInt128.Type, forKey key: Key) -> UInt128?

  /// Call `KeyedDecodingContainerProtocol.decodeIfPresent` for a value of type `T?`.
  func decodeIfPresent(_ type: T.Type, forKey key: Key) -> T?

  /// Call `KeyedDecodingContainerProtocol.decode` for a value of type `Int128`.
  func decode(_ type: Int128.Type, forKey key: Key) -> Int128

  /// Call `KeyedDecodingContainerProtocol.decode` for a value of type `UInt128`.
  func decode(_ type: UInt128.Type, forKey key: Key) -> UInt128

}
