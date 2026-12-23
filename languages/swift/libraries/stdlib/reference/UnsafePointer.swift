/// Operations declared on `UnsafePointer` by the Swift standard library.
extension UnsafePointer {

  /// Read the property `UnsafePointer.customPlaygroundQuickLook` for a value of type `PlaygroundQuickLook`.
  var customPlaygroundQuickLook: PlaygroundQuickLook

  /// Read the property `UnsafePointer.hashValue` for a value of type `Int`.
  var hashValue: Int

  /// Deallocates the memory block previously allocated at this pointer.
  func deallocate() -> Void

  /// Accesses the instance referenced by this pointer.
  var pointee: Pointee

  /// Executes the given closure while temporarily binding memory to the specified number of instances of type `T`.
  func withMemoryRebound(to type: T.Type, capacity count: Int, _ body: (_ pointer: UnsafePointer<T>) throws(E) -> Result) -> Result

  /// Obtain a pointer to the stored property referred to by a key path.
  func pointer(to property: KeyPath<Pointee, Property>) -> UnsafePointer<Property>?

}
