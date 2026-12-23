/// Operations declared on `KeyedDecodingContainer` by the Swift standard library.
extension KeyedDecodingContainer {

  /// The path of coding keys taken to get to this point in decoding.
  var codingPath: [any CodingKey]

  /// All the keys the decoder has for this container.
  var allKeys: [Key]

  /// Returns a Boolean value indicating whether the decoder contains a value associated with the given key.
  func contains(_ key: Key) -> Bool

  /// Decodes a null value for the given key.
  func decodeNil(forKey key: Key) -> Bool

  /// Decodes a value of the given type for the given key.
  func decode(_ type: Bool.Type, forKey key: Key) -> Bool

  /// Decodes a value of the given type for the given key.
  func decode(_ type: String.Type, forKey key: Key) -> String

  /// Decodes a value of the given type for the given key.
  func decode(_ type: Double.Type, forKey key: Key) -> Double

  /// Decodes a value of the given type for the given key.
  func decode(_ type: Float.Type, forKey key: Key) -> Float

  /// Decodes a value of the given type for the given key.
  func decode(_ type: Int.Type, forKey key: Key) -> Int

  /// Decodes a value of the given type for the given key.
  func decode(_ type: Int8.Type, forKey key: Key) -> Int8

  /// Decodes a value of the given type for the given key.
  func decode(_ type: Int16.Type, forKey key: Key) -> Int16

  /// Decodes a value of the given type for the given key.
  func decode(_ type: Int32.Type, forKey key: Key) -> Int32

  /// Decodes a value of the given type for the given key.
  func decode(_ type: Int64.Type, forKey key: Key) -> Int64

  /// Decodes a value of the given type for the given key.
  func decode(_ type: Int128.Type, forKey key: Key) -> Int128

  /// Decodes a value of the given type for the given key.
  func decode(_ type: UInt.Type, forKey key: Key) -> UInt

  /// Decodes a value of the given type for the given key.
  func decode(_ type: UInt8.Type, forKey key: Key) -> UInt8

  /// Decodes a value of the given type for the given key.
  func decode(_ type: UInt16.Type, forKey key: Key) -> UInt16

  /// Decodes a value of the given type for the given key.
  func decode(_ type: UInt32.Type, forKey key: Key) -> UInt32

  /// Decodes a value of the given type for the given key.
  func decode(_ type: UInt64.Type, forKey key: Key) -> UInt64

  /// Decodes a value of the given type for the given key.
  func decode(_ type: UInt128.Type, forKey key: Key) -> UInt128

  /// Decodes a value of the given type for the given key.
  func decode(_ type: T.Type, forKey key: Key) -> T

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: Bool.Type, forKey key: Key) -> Bool?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: String.Type, forKey key: Key) -> String?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: Double.Type, forKey key: Key) -> Double?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: Float.Type, forKey key: Key) -> Float?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: Int.Type, forKey key: Key) -> Int?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: Int8.Type, forKey key: Key) -> Int8?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: Int16.Type, forKey key: Key) -> Int16?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: Int32.Type, forKey key: Key) -> Int32?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: Int64.Type, forKey key: Key) -> Int64?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: Int128.Type, forKey key: Key) -> Int128?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: UInt.Type, forKey key: Key) -> UInt?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: UInt8.Type, forKey key: Key) -> UInt8?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: UInt16.Type, forKey key: Key) -> UInt16?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: UInt32.Type, forKey key: Key) -> UInt32?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: UInt64.Type, forKey key: Key) -> UInt64?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: UInt128.Type, forKey key: Key) -> UInt128?

  /// Decodes a value of the given type for the given key, if present.
  func decodeIfPresent(_ type: T.Type, forKey key: Key) -> T?

  /// Returns the data stored for the given key as represented in a container keyed by the given key type.
  func nestedContainer(keyedBy type: NestedKey.Type, forKey key: Key) -> KeyedDecodingContainer<NestedKey>

  /// Returns the data stored for the given key as represented in an unkeyed container.
  func nestedUnkeyedContainer(forKey key: Key) -> any UnkeyedDecodingContainer

  /// Returns a `Decoder` instance for decoding `super` from the container associated with the default `super` key.
  func superDecoder() -> any Decoder

  /// Returns a `Decoder` instance for decoding `super` from the container associated with the given key.
  func superDecoder(forKey key: Key) -> any Decoder

}
