/// Operations declared on `MemoryLayout` by the Swift standard library.
extension MemoryLayout {

  /// The contiguous memory footprint of `T`, in bytes.
  static var size: Int

  /// The number of bytes from the start of one instance of `T` to the start of the next when stored in contiguous memory or in an `Array<T>`.
  static var stride: Int

  /// The default memory alignment of `T`, in bytes.
  static var alignment: Int

  /// The typed-allocation type descriptor for `T`.
  static var typedAllocationID: UInt64

  /// Returns the contiguous memory footprint of the given instance.
  static func size(ofValue value: borrowing T) -> Int

  /// Returns the number of bytes from the start of one instance of `T` to the start of the next when stored in contiguous memory or in an `Array<T>`.
  static func stride(ofValue value: borrowing T) -> Int

  /// Returns the default memory alignment of `T`.
  static func alignment(ofValue value: borrowing T) -> Int

  /// Returns the offset of an inline stored property within a type's in-memory representation.
  static func offset(of key: PartialKeyPath<T>) -> Int?

}
