/// Operations declared on `UInt64` by the Swift standard library.
extension UInt64 {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A mirror that reflects the `UInt64` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `UInt64` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
