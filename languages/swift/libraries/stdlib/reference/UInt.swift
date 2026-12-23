/// Operations declared on `UInt` by the Swift standard library.
extension UInt {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A mirror that reflects the `UInt` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `UInt` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
