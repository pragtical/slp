/// Operations declared on `DebugDescription` by the Swift standard library.
extension DebugDescription {

  /// Returns a string representation of `value` for display by the `po` LLDB command.
  static func stringForPrintObject(_ value: Any) -> String

  /// Access the type member `DebugDescription.stringForPrintObject` for a value of type `(Bool, String)`.
  static func stringForPrintObject(_ pointer: UnsafeRawPointer?, mangledTypeName: String) -> (Bool, String)

}
