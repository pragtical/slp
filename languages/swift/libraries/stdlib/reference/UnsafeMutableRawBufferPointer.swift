/// Operations declared on `UnsafeMutableRawBufferPointer` by the Swift standard library.
extension UnsafeMutableRawBufferPointer {

  /// Access the type member `UnsafeMutableRawBufferPointer.allocate` for a value of type `UnsafeMutableRawBufferPointer`.
  static func allocate(count: Int) -> UnsafeMutableRawBufferPointer

  /// Call `UnsafeMutableRawBufferPointer.copyBytes`.
  func copyBytes(from source: UnsafeRawBufferPointer) -> Void

}
