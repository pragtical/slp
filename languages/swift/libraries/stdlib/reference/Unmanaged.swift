/// Operations declared on `Unmanaged` by the Swift standard library.
extension Unmanaged {

  /// Unsafely turns an opaque C pointer into an unmanaged class reference.
  static func fromOpaque(@_nonEphemeral _ value: UnsafeRawPointer) -> Unmanaged

  /// Unsafely converts an unmanaged class reference to a pointer.
  func toOpaque() -> UnsafeMutableRawPointer

  /// Creates an unmanaged reference with an unbalanced retain.
  static func passRetained(_ value: Instance) -> Unmanaged

  /// Creates an unmanaged reference without performing an unbalanced retain.
  static func passUnretained(_ value: Instance) -> Unmanaged

  /// Gets the value of this unmanaged reference as a managed reference without consuming an unbalanced retain of it.
  func takeUnretainedValue() -> Instance

  /// Gets the value of this unmanaged reference as a managed reference and consumes an unbalanced retain of it.
  func takeRetainedValue() -> Instance

  /// Performs an unbalanced retain of the object.
  func retain() -> Unmanaged

  /// Performs an unbalanced release of the object.
  func release() -> Void

  /// Performs an unbalanced autorelease of the object.
  func autorelease() -> Unmanaged

}
