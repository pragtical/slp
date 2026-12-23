/// Operations declared on `Slice` by the Swift standard library.
extension Slice {

  /// The underlying collection of the slice.
  var base: Base

  /// Read the property `Slice.startIndex` for a value of type `Index`.
  var startIndex: Index

  /// Read the property `Slice.endIndex` for a value of type `Index`.
  var endIndex: Index

  /// Read the property `Slice.indices` for a value of type `Indices`.
  var indices: Indices

  /// Call `Slice.index` for a value of type `Index`.
  func index(after i: Index) -> Index

  /// Call `Slice.formIndex`.
  func formIndex(after i: inout Index) -> Void

  /// Returns an index that is the specified distance from the given index.
  func index(_ i: Index, offsetBy n: Int) -> Index

  /// Returns an index that is the specified distance from the given index, unless that distance is beyond a given limiting index.
  func index(_ i: Index, offsetBy n: Int, limitedBy limit: Index) -> Index?

  /// Call `Slice.distance` for a value of type `Int`.
  func distance(from start: Index, to end: Index) -> Int

  /// Call `Slice.withContiguousStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousStorageIfAvailable(_ body: (UnsafeBufferPointer<Element>) throws -> R) -> R?

  /// Call `Slice.index` for a value of type `Index`.
  func index(before i: Index) -> Index

  /// Call `Slice.formIndex`.
  func formIndex(before i: inout Index) -> Void

  /// Call `Slice.withContiguousMutableStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousMutableStorageIfAvailable(_ body: (inout UnsafeMutableBufferPointer<Element>) throws -> R) -> R?

  /// Call `Slice.replaceSubrange`.
  func replaceSubrange(_ subRange: Range<Index>, with newElements: C) -> Void

  /// Call `Slice.insert`.
  func insert(_ newElement: Base.Element, at i: Index) -> Void

  /// Call `Slice.insert`.
  func insert(contentsOf newElements: S, at i: Index) -> Void

  /// Call `Slice.remove` for a value of type `Base.Element`.
  func remove(at i: Index) -> Base.Element

  /// Call `Slice.removeSubrange`.
  func removeSubrange(_ bounds: Range<Index>) -> Void

  /// Copies from a collection of `UInt8` into this buffer slice's memory.
  func copyBytes(from source: C) -> Void

  /// Initializes the memory referenced by this buffer slice with the given value, binds the memory to the value's type, and returns a typed buffer of the initialized memory.
  func initializeMemory(as type: T.Type, repeating repeatedValue: T) -> UnsafeMutableBufferPointer<T>

  /// Initializes the buffer's memory with the given elements, binding the initialized memory to the elements' type.
  func initializeMemory(as type: S.Element.Type, from source: S) -> (unwritten: S.Iterator, initialized: UnsafeMutableBufferPointer<S.Element>)

  /// Initializes the buffer slice's memory with every element of the source, binding the initialized memory to the elements' type.
  func initializeMemory(as type: C.Element.Type, fromContentsOf source: C) -> UnsafeMutableBufferPointer<C.Element>

  /// Moves every element of an initialized source buffer into the uninitialized memory referenced by this buffer slice, leaving the source memory uninitialized and this slice's memory initialized.
  func moveInitializeMemory(as type: T.Type, fromContentsOf source: UnsafeMutableBufferPointer<T>) -> UnsafeMutableBufferPointer<T>

  /// Moves every element from an initialized source buffer slice into the uninitialized memory referenced by this buffer slice, leaving the source memory uninitialized and this slice's memory initialized.
  func moveInitializeMemory(as type: T.Type, fromContentsOf source: Slice<UnsafeMutableBufferPointer<T>>) -> UnsafeMutableBufferPointer<T>

  /// Binds this buffer slice’s memory to the specified type and returns a typed buffer of the bound memory.
  func bindMemory(to type: T.Type) -> UnsafeMutableBufferPointer<T>

  /// Executes the given closure while temporarily binding the buffer slice to instances of type `T`.
  func withMemoryRebound(to type: T.Type, _ body: (UnsafeMutableBufferPointer<T>) throws(E) -> Result) -> Result

  /// Returns a typed buffer to the memory referenced by this buffer slice, assuming that the memory is already bound to the specified type.
  func assumingMemoryBound(to type: T.Type) -> UnsafeMutableBufferPointer<T>

  /// Returns a new instance of the given type, read from the specified offset into the buffer pointer slice's raw memory.
  func load(fromByteOffset offset: Int = 0, as type: T.Type) -> T

  /// Returns a new instance of the given type, read from the specified offset into the buffer pointer slice's raw memory.
  func loadUnaligned(fromByteOffset offset: Int = 0, as type: T.Type) -> T

  /// Stores a value's bytes into the buffer pointer slice's raw memory at the specified byte offset.
  func storeBytes(of value: T, toByteOffset offset: Int = 0, as type: T.Type) -> Void

  /// Binds this buffer slice’s memory to the specified type and returns a typed buffer of the bound memory.
  func bindMemory(to type: T.Type) -> UnsafeBufferPointer<T>

  /// Executes the given closure while temporarily binding the buffer slice to instances of type `T`.
  func withMemoryRebound(to type: T.Type, _ body: (UnsafeBufferPointer<T>) throws(E) -> Result) -> Result

  /// Returns a typed buffer to the memory referenced by this buffer slice, assuming that the memory is already bound to the specified type.
  func assumingMemoryBound(to type: T.Type) -> UnsafeBufferPointer<T>

  /// Initializes every element in this buffer slice's memory to a copy of the given value.
  func initialize(repeating repeatedValue: Element) -> Void

  /// Initializes the buffer slice's memory with the given elements.
  func initialize(from source: S) -> (unwritten: S.Iterator, index: Index)

  /// Initializes the buffer slice's memory with with every element of the source.
  func initialize(fromContentsOf source: some Collection<Element>) -> Index

  /// Updates every element of this buffer slice's initialized memory.
  func update(repeating repeatedValue: Element) -> Void

  /// Updates the buffer slice's initialized memory with the given elements.
  func update(from source: S) -> (unwritten: S.Iterator, index: Index)

  /// Updates the buffer slice's initialized memory with every element of the source.
  func update(fromContentsOf source: some Collection<Element>) -> Index

  /// Moves every element of an initialized source buffer into the uninitialized memory referenced by this buffer slice, leaving the source memory uninitialized and this buffer slice's memory initialized.
  func moveInitialize(fromContentsOf source: UnsafeMutableBufferPointer<Element>) -> Index

  /// Moves every element of an initialized source buffer slice into the uninitialized memory referenced by this buffer slice, leaving the source memory uninitialized and this buffer slice's memory initialized.
  func moveInitialize(fromContentsOf source: Slice<UnsafeMutableBufferPointer<Element>>) -> Index

  /// Updates this buffer slice's initialized memory by moving every element from the source buffer, leaving the source memory uninitialized.
  func moveUpdate(fromContentsOf source: UnsafeMutableBufferPointer<Element>) -> Index

  /// Updates this buffer slice's initialized memory by moving every element from the source buffer slice, leaving the source memory uninitialized.
  func moveUpdate(fromContentsOf source: Slice<UnsafeMutableBufferPointer<Element>>) -> Index

  /// Deinitializes every instance in this buffer slice.
  func deinitialize() -> UnsafeMutableRawBufferPointer

  /// Initializes the element at `index` to the given value.
  func initializeElement(at index: Int, to value: Element) -> Void

  /// Retrieves and returns the element at `index`, leaving that element's underlying memory uninitialized.
  func moveElement(from index: Index) -> Element

  /// Deinitializes the memory underlying the element at `index`.
  func deinitializeElement(at index: Base.Index) -> Void

  /// Call `Slice.withContiguousMutableStorageIfAvailable` for a value of type `R) -> R?`.
  func withContiguousMutableStorageIfAvailable(_ body: (_ buffer: inout UnsafeMutableBufferPointer<Element>) throws -> R) -> R?

}
