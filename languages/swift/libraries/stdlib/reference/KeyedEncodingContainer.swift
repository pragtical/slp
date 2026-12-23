/// Operations declared on `KeyedEncodingContainer` by the Swift standard library.
extension KeyedEncodingContainer {

  /// The path of coding keys taken to get to this point in encoding.
  var codingPath: [any CodingKey]

  /// Encodes a null value for the given key.
  func encodeNil(forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: Bool, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: String, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: Double, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: Float, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: Int, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: Int8, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: Int16, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: Int32, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: Int64, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: Int128, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: UInt, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: UInt8, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: UInt16, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: UInt32, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: UInt64, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: UInt128, forKey key: Key) -> Void

  /// Encodes the given value for the given key.
  func encode(_ value: T, forKey key: Key) -> Void

  /// Encodes a reference to the given object only if it is encoded unconditionally elsewhere in the payload (previously, or in the future).
  func encodeConditional(_ object: T, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: Bool?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: String?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: Double?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: Float?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: Int?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: Int8?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: Int16?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: Int32?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: Int64?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: Int128?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: UInt?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: UInt8?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: UInt16?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: UInt32?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: UInt64?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: UInt128?, forKey key: Key) -> Void

  /// Encodes the given value for the given key if it is not `nil`.
  func encodeIfPresent(_ value: T?, forKey key: Key) -> Void

  /// Stores a keyed encoding container for the given key and returns it.
  func nestedContainer(keyedBy keyType: NestedKey.Type, forKey key: Key) -> KeyedEncodingContainer<NestedKey>

  /// Stores an unkeyed encoding container for the given key and returns it.
  func nestedUnkeyedContainer(forKey key: Key) -> any UnkeyedEncodingContainer

  /// Stores a new nested container for the default `super` key and returns a new encoder instance for encoding `super` into that container.
  func superEncoder() -> any Encoder

  /// Stores a new nested container for the given key and returns a new encoder instance for encoding `super` into that container.
  func superEncoder(forKey key: Key) -> any Encoder

}
