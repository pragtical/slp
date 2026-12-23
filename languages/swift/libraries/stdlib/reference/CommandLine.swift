/// Operations declared on `CommandLine` by the Swift standard library.
extension CommandLine {

  /// Access to the raw argc value from C.
  static var argc: Int32

  /// Access to the raw argv value from C.
  static var unsafeArgv: UnsafeMutablePointer<UnsafeMutablePointer<Int8>?>

  /// An array that provides access to this program's command line arguments.
  static var arguments: [String]

}
