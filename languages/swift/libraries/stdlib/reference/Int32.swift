/// Operations declared on `Int32` by the Swift standard library.
extension Int32 {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A mirror that reflects the `Int32` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `Int32` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
