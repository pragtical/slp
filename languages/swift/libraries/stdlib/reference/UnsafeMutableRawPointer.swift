/// Operations declared on `UnsafeMutableRawPointer` by the Swift standard library.
extension UnsafeMutableRawPointer {

  /// Read the property `UnsafeMutableRawPointer.customPlaygroundQuickLook` for a value of type `_PlaygroundQuickLook`.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

  /// Access the type member `UnsafeMutableRawPointer.allocate` for a value of type `UnsafeMutableRawPointer`.
  static func allocate(bytes size: Int, alignedTo alignment: Int) -> UnsafeMutableRawPointer

  /// Call `UnsafeMutableRawPointer.deallocate`.
  func deallocate(bytes _: Int, alignedTo _: Int) -> Void

  /// Call `UnsafeMutableRawPointer.copyBytes`.
  func copyBytes(from source: UnsafeRawPointer, count: Int) -> Void

  /// Call `UnsafeMutableRawPointer.initializeMemory` for a value of type `UnsafeMutablePointer<T>`.
  func initializeMemory(as type: T.Type, at offset: Int = 0, count: Int = 1, to repeatedValue: T) -> UnsafeMutablePointer<T>

  /// Call `UnsafeMutableRawPointer.initializeMemory` for a value of type `UnsafeMutablePointer<C.Element>`.
  func initializeMemory(as type: C.Element.Type, from source: C) -> UnsafeMutablePointer<C.Element>

  /// Allocates uninitialized memory with the specified size and alignment.
  static func allocate(byteCount: Int, alignment: Int) -> UnsafeMutableRawPointer

  /// Deallocates the previously allocated memory block referenced by this pointer.
  func deallocate() -> Void

  /// Binds the memory to the specified type and returns a typed pointer to the bound memory.
  func bindMemory(to type: T.Type, capacity count: Int) -> UnsafeMutablePointer<T>

  /// Executes the given closure while temporarily binding memory to the specified number of instances of type `T`.
  func withMemoryRebound(to type: T.Type, capacity count: Int, _ body: (_ pointer: UnsafeMutablePointer<T>) throws(E) -> Result) -> Result

  /// Returns a typed pointer to the memory referenced by this pointer, assuming that the memory is already bound to the specified type.
  func assumingMemoryBound(to: T.Type) -> UnsafeMutablePointer<T>

  /// Initializes the memory referenced by this pointer with the given value, binds the memory to the value's type, and returns a typed pointer to the initialized memory.
  func initializeMemory(as type: T.Type, to value: consuming T) -> UnsafeMutablePointer<T>

  /// Initializes the memory referenced by this pointer with the given value, binds the memory to the value's type, and returns a typed pointer to the initialized memory.
  func initializeMemory(as type: T.Type, repeating repeatedValue: T, count: Int) -> UnsafeMutablePointer<T>

  /// Initializes the memory referenced by this pointer with the values starting at the given pointer, binds the memory to the values' type, and returns a typed pointer to the initialized memory.
  func initializeMemory(as type: T.Type, from source: UnsafePointer<T>, count: Int) -> UnsafeMutablePointer<T>

  /// Initializes the memory referenced by this pointer with the values starting at the given pointer, binds the memory to the values' type, deinitializes the source memory, and returns a typed pointer to the newly initialized memory.
  func moveInitializeMemory(as type: T.Type, from source: UnsafeMutablePointer<T>, count: Int) -> UnsafeMutablePointer<T>

  /// Returns a new instance of the given type, constructed from the raw memory at the specified offset.
  func load(fromByteOffset offset: Int = 0, as type: T.Type) -> T

  /// Returns a new instance of the given type, constructed from the raw memory at the specified offset.
  func loadUnaligned(fromByteOffset offset: Int = 0, as type: T.Type) -> T

  /// Stores the given value's bytes into raw memory at the specified offset.
  func storeBytes(of value: T, toByteOffset offset: Int = 0, as type: T.Type) -> Void

  /// Copies the specified number of bytes from the given raw pointer's memory into this pointer's memory.
  func copyMemory(from source: UnsafeRawPointer, byteCount: Int) -> Void

  /// Call `UnsafeMutableRawPointer.advanced` for a value of type `UnsafeMutableRawPointer`.
  func advanced(by n: Int) -> UnsafeMutableRawPointer

  /// Obtain the next pointer properly aligned to store a value of type `T`.
  func alignedUp(for type: T.Type) -> Self

  /// Obtain the preceding pointer properly aligned to store a value of type `T`.
  func alignedDown(for type: T.Type) -> Self

  /// Obtain the next pointer whose bit pattern is a multiple of `alignment`.
  func alignedUp(toMultipleOf alignment: Int) -> Self

  /// Obtain the preceding pointer whose bit pattern is a multiple of `alignment`.
  func alignedDown(toMultipleOf alignment: Int) -> Self

}
