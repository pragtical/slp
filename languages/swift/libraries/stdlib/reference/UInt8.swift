/// Operations declared on `UInt8` by the Swift standard library.
extension UInt8 {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A mirror that reflects the `UInt8` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `UInt8` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
