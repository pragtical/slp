/// Operations declared on `UnkeyedEncodingContainer` by the Swift standard library.
extension UnkeyedEncodingContainer {

  /// Call `UnkeyedEncodingContainer.encodeConditional`.
  func encodeConditional(_ object: T) -> Void

  /// Call `UnkeyedEncodingContainer.encode`.
  func encode(contentsOf sequence: T) -> Void

  /// Call `UnkeyedEncodingContainer.encode`.
  func encode(_ value: Int128) -> Void

  /// Call `UnkeyedEncodingContainer.encode`.
  func encode(_ value: UInt128) -> Void

}
