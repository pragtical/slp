/// Operations declared on `ConstantVPrintFInterpolation` by the Swift standard library.
extension ConstantVPrintFInterpolation {

  /// Defines interpolation for UnsafeRawBufferPointer.
  func appendInterpolation(_ pointer: @autoclosure @escaping () -> UnsafeRawBufferPointer) -> Void

  /// Defines interpolation for UnsafeRawPointer.
  func appendInterpolation(_ pointer: @autoclosure @escaping () -> UnsafeRawPointer) -> Void

  /// Defines interpolation for expressions of type Int.
  func appendInterpolation(_ number: @autoclosure @escaping () -> Int, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Call `ConstantVPrintFInterpolation.appendInterpolation` for a value of type `Int8, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void`.
  func appendInterpolation(_ number: @autoclosure @escaping () -> Int8, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Call `ConstantVPrintFInterpolation.appendInterpolation` for a value of type `Int16, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void`.
  func appendInterpolation(_ number: @autoclosure @escaping () -> Int16, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Call `ConstantVPrintFInterpolation.appendInterpolation` for a value of type `Int32, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void`.
  func appendInterpolation(_ number: @autoclosure @escaping () -> Int32, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Call `ConstantVPrintFInterpolation.appendInterpolation` for a value of type `Int64, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void`.
  func appendInterpolation(_ number: @autoclosure @escaping () -> Int64, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Defines interpolation for expressions of type UInt.
  func appendInterpolation(_ number: @autoclosure @escaping () -> UInt, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Call `ConstantVPrintFInterpolation.appendInterpolation` for a value of type `UInt8, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void`.
  func appendInterpolation(_ number: @autoclosure @escaping () -> UInt8, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Call `ConstantVPrintFInterpolation.appendInterpolation` for a value of type `UInt16, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void`.
  func appendInterpolation(_ number: @autoclosure @escaping () -> UInt16, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Call `ConstantVPrintFInterpolation.appendInterpolation` for a value of type `UInt32, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void`.
  func appendInterpolation(_ number: @autoclosure @escaping () -> UInt32, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Call `ConstantVPrintFInterpolation.appendInterpolation` for a value of type `UInt64, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void`.
  func appendInterpolation(_ number: @autoclosure @escaping () -> UInt64, format: ConstantVPrintFIntegerFormatting = .decimal) -> Void

  /// Defines interpolation for expressions of type Int.
  func appendInterpolation(_ number: @autoclosure @escaping () -> T, format: ConstantVPrintFIntegerFormatting = .decimal, attributes: String) -> Void

  /// Call `ConstantVPrintFInterpolation.appendLiteral`.
  func appendLiteral(_ literal: String) -> Void

  /// Defines interpolation for expressions of type String.
  func appendInterpolation(_ argumentString: @autoclosure @escaping () -> String) -> Void

  /// Defines interpolation for values conforming to CustomStringConvertible. The values are displayed using the description methods on them.
  func appendInterpolation(_ value: @autoclosure @escaping () -> T) -> Void

  /// Defines interpolation for meta-types.
  func appendInterpolation(_ value: @autoclosure @escaping () -> Any.Type) -> Void

}
