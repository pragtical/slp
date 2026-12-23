/// Operations declared on `Hasher` by the Swift standard library.
extension Hasher {

  /// Adds the given value to this hasher, mixing its essential parts into the hasher state.
  func combine(_ value: borrowing H) -> Void

  /// Adds the contents of the given buffer to this hasher, mixing it into the hasher state.
  func combine(bytes: UnsafeRawBufferPointer) -> Void

  /// Finalizes the hasher state and returns the hash value.
  func finalize() -> Int

  /// Adds the contents of the given buffer to this hasher, mixing it into the hasher state.
  func combine(bytes: RawSpan) -> Void

}
