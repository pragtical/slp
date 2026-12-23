/// Operations declared on `UInt32` by the Swift standard library.
extension UInt32 {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A mirror that reflects the `UInt32` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `UInt32` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
