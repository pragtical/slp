/// Operations declared on `UnsafeRawPointer` by the Swift standard library.
extension UnsafeRawPointer {

  /// Read the property `UnsafeRawPointer.customPlaygroundQuickLook` for a value of type `_PlaygroundQuickLook`.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

  /// Deallocates the previously allocated memory block referenced by this pointer.
  func deallocate() -> Void

  /// Binds the memory to the specified type and returns a typed pointer to the bound memory.
  func bindMemory(to type: T.Type, capacity count: Int) -> UnsafePointer<T>

  /// Executes the given closure while temporarily binding memory to the specified number of instances of type `T`.
  func withMemoryRebound(to type: T.Type, capacity count: Int, _ body: (_ pointer: UnsafePointer<T>) throws(E) -> Result) -> Result

  /// Returns a typed pointer to the memory referenced by this pointer, assuming that the memory is already bound to the specified type.
  func assumingMemoryBound(to: T.Type) -> UnsafePointer<T>

  /// Returns a new instance of the given type, constructed from the raw memory at the specified offset.
  func load(fromByteOffset offset: Int = 0, as type: T.Type) -> T

  /// Returns a new instance of the given type, constructed from the raw memory at the specified offset.
  func loadUnaligned(fromByteOffset offset: Int = 0, as type: T.Type) -> T

  /// Call `UnsafeRawPointer.advanced` for a value of type `UnsafeRawPointer`.
  func advanced(by n: Int) -> UnsafeRawPointer

  /// Obtain the next pointer properly aligned to store a value of type `T`.
  func alignedUp(for type: T.Type) -> Self

  /// Obtain the preceding pointer properly aligned to store a value of type `T`.
  func alignedDown(for type: T.Type) -> Self

  /// Obtain the next pointer whose bit pattern is a multiple of `alignment`.
  func alignedUp(toMultipleOf alignment: Int) -> Self

  /// Obtain the preceding pointer whose bit pattern is a multiple of `alignment`.
  func alignedDown(toMultipleOf alignment: Int) -> Self

}
