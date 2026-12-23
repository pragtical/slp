/// Operations declared on `ManagedBufferPointer` by the Swift standard library.
extension ManagedBufferPointer {

  /// The stored `Header` instance.
  var header: Header

  /// Returns the object instance being used for storage.
  var buffer: AnyObject

  /// The actual number of elements that can be stored in this object.
  var capacity: Int

  /// Call `body` with an `UnsafeMutablePointer` to the stored `Header`.
  func withUnsafeMutablePointerToHeader(_ body: (UnsafeMutablePointer<Header>) throws(E) -> R) -> R

  /// Call `body` with an `UnsafeMutablePointer` to the `Element` storage.
  func withUnsafeMutablePointerToElements(_ body: (UnsafeMutablePointer<Element>) throws(E) -> R) -> R

  /// Call `body` with `UnsafeMutablePointer`s to the stored `Header` and raw `Element` storage.
  func withUnsafeMutablePointers(_ body: ( UnsafeMutablePointer<Header>, UnsafeMutablePointer<Element> ) throws(E) -> R) -> R

  /// Returns `true` if `self` holds the only strong reference to its buffer; otherwise, returns `false`.
  func isUniqueReference() -> Bool

}
