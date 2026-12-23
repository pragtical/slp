/// Operations declared on `ManagedBuffer` by the Swift standard library.
extension ManagedBuffer {

  /// Call `ManagedBuffer.create` for a value of type `Header) -> ManagedBuffer<Header, Element>`.
  func create(minimumCapacity: Int, makingHeaderWith factory: (ManagedBuffer<Header, Element>) throws -> Header) -> ManagedBuffer<Header, Element>

  /// The actual number of elements that can be stored in this object.
  var capacity: Int

  /// Call `body` with an `UnsafeMutablePointer` to the stored `Header`.
  func withUnsafeMutablePointerToHeader(_ body: (UnsafeMutablePointer<Header>) throws(E) -> R) -> R

  /// Call `body` with an `UnsafeMutablePointer` to the `Element` storage.
  func withUnsafeMutablePointerToElements(_ body: (UnsafeMutablePointer<Element>) throws(E) -> R) -> R

  /// Call `body` with `UnsafeMutablePointer`s to the stored `Header` and raw `Element` storage.
  func withUnsafeMutablePointers(_ body: ( UnsafeMutablePointer<Header>, UnsafeMutablePointer<Element> ) throws(E) -> R) -> R

}
