/// Operations declared on `DefaultStringInterpolation` by the Swift standard library.
extension DefaultStringInterpolation {

  /// Appends a literal segment of a string interpolation.
  func appendLiteral(_ literal: String) -> Void

  /// Interpolates the given value's textual representation into the string literal being created.
  func appendInterpolation(_ value: T) -> Void

  /// Call `DefaultStringInterpolation.appendInterpolation`.
  func appendInterpolation(_ value: Any.Type) -> Void

  /// Interpolates the given optional value's textual representation, or the specified default string, into the string literal being created.
  func appendInterpolation(_ value: T?, default: @autoclosure () -> some StringProtocol) -> Void

  /// Read the property `DefaultStringInterpolation.description` for a value of type `String`.
  var description: String

  /// Call `DefaultStringInterpolation.write`.
  func write(_ string: String) -> Void

}
