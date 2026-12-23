/// Operations declared on `UnsafeMutablePointer` by the Swift standard library.
extension UnsafeMutablePointer {

  /// Call `UnsafeMutablePointer.initialize`.
  func initialize(to newValue: Pointee, count: Int = 1) -> Void

  /// Call `UnsafeMutablePointer.deinitialize` for a value of type `UnsafeMutableRawPointer`.
  func deinitialize() -> UnsafeMutableRawPointer

  /// Call `UnsafeMutablePointer.deallocate`.
  func deallocate(capacity: Int) -> Void

  /// Call `UnsafeMutablePointer.initialize`.
  func initialize(from source: C) -> Void

  /// Read the property `UnsafeMutablePointer.customPlaygroundQuickLook` for a value of type `PlaygroundQuickLook`.
  var customPlaygroundQuickLook: PlaygroundQuickLook

  /// Read the property `UnsafeMutablePointer.hashValue` for a value of type `Int`.
  var hashValue: Int

  /// Allocates uninitialized memory for the specified number of instances of type `Pointee`.
  static func allocate(capacity count: Int) -> UnsafeMutablePointer<Pointee>

  /// Deallocates the memory block previously allocated at this pointer.
  func deallocate() -> Void

  /// Reads or updates the instance referenced by this pointer.
  var pointee: Pointee

  /// Initializes this pointer's memory with the specified number of consecutive copies of the given value.
  func initialize(repeating repeatedValue: Pointee, count: Int) -> Void

  /// Initializes this pointer's memory with a single instance of the given value.
  func initialize(to value: consuming Pointee) -> Void

  /// Retrieves and returns the referenced instance, returning the pointer's memory to an uninitialized state.
  func move() -> Pointee

  /// Update this pointer's initialized memory with the specified number of consecutive copies of the given value.
  func update(repeating repeatedValue: Pointee, count: Int) -> Void

  /// Call `UnsafeMutablePointer.assign`.
  func assign(repeating repeatedValue: Pointee, count: Int) -> Void

  /// Update this pointer's initialized memory with the specified number of instances, copied from the given pointer's memory.
  func update(from source: UnsafePointer<Pointee>, count: Int) -> Void

  /// Call `UnsafeMutablePointer.assign`.
  func assign(from source: UnsafePointer<Pointee>, count: Int) -> Void

  /// Moves instances from initialized source memory into the uninitialized memory referenced by this pointer, leaving the source memory uninitialized and the memory referenced by this pointer initialized.
  func moveInitialize(@_nonEphemeral from source: UnsafeMutablePointer, count: Int) -> Void

  /// Initializes the memory referenced by this pointer with the values starting at the given pointer.
  func initialize(from source: UnsafePointer<Pointee>, count: Int) -> Void

  /// Update this pointer's initialized memory by moving the specified number of instances the source pointer's memory, leaving the source memory uninitialized.
  func moveUpdate(@_nonEphemeral from source: UnsafeMutablePointer, count: Int) -> Void

  /// Call `UnsafeMutablePointer.moveAssign`.
  func moveAssign(@_nonEphemeral from source: UnsafeMutablePointer, count: Int) -> Void

  /// Deinitializes the specified number of values starting at this pointer.
  func deinitialize(count: Int) -> UnsafeMutableRawPointer

  /// Executes the given closure while temporarily binding memory to the specified number of instances of the given type.
  func withMemoryRebound(to type: T.Type, capacity count: Int, _ body: (_ pointer: UnsafeMutablePointer<T>) throws(E) -> Result) -> Result

  /// Obtain a pointer to the stored property referred to by a key path.
  func pointer(to property: KeyPath<Pointee, Property>) -> UnsafePointer<Property>?

  /// Obtain a mutable pointer to the stored property referred to by a key path.
  func pointer(to property: WritableKeyPath<Pointee, Property>) -> UnsafeMutablePointer<Property>?

}
