/// Operations declared on `ConstantVPrintFIntegerFormatting` by the Swift standard library.
extension ConstantVPrintFIntegerFormatting {

  /// Displays an interpolated integer as a decimal number with the specified number of digits and an optional sign.
  static func decimal(explicitPositiveSign: Bool = false, minDigits: @escaping @autoclosure () -> Int) -> ConstantVPrintFIntegerFormatting

  /// Displays an interpolated integer as a decimal number with an optional sign.
  static func decimal(explicitPositiveSign: Bool = false) -> ConstantVPrintFIntegerFormatting

  /// Displays an interpolated integer as a decimal number. This is the default format for integers.
  static var decimal: ConstantVPrintFIntegerFormatting

  /// Displays an interpolated unsigned integer as a hexadecimal number with the specified parameters. This formatting option should be used only with unsigned integers.
  static func hex(explicitPositiveSign: Bool = false, includePrefix: Bool = false, uppercase: Bool = false, minDigits: @escaping @autoclosure () -> Int) -> ConstantVPrintFIntegerFormatting

  /// Displays an interpolated unsigned integer as a hexadecimal number with the specified parameters. This formatting option should be used only with unsigned integers.
  static func hex(explicitPositiveSign: Bool = false, includePrefix: Bool = false, uppercase: Bool = false) -> ConstantVPrintFIntegerFormatting

  /// Displays an interpolated unsigned integer as a hexadecimal number. This formatting option should be used only with unsigned integers.
  static var hex: ConstantVPrintFIntegerFormatting

  /// Displays an interpolated unsigned integer as an octal number with the specified parameters. This formatting option should be used only with unsigned integers.
  static func octal(explicitPositiveSign: Bool = false, includePrefix: Bool = false, uppercase: Bool = false, minDigits: @autoclosure @escaping () -> Int) -> ConstantVPrintFIntegerFormatting

  /// Displays an interpolated unsigned integer as an octal number with the specified parameters. This formatting option should be used only with unsigned integers.
  static func octal(explicitPositiveSign: Bool = false, includePrefix: Bool = false, uppercase: Bool = false) -> ConstantVPrintFIntegerFormatting

  /// Displays an interpolated unsigned integer as an octal number. This formatting option should be used only with unsigned integers.
  static var octal: ConstantVPrintFIntegerFormatting

}
