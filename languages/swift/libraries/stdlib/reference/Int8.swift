/// Operations declared on `Int8` by the Swift standard library.
extension Int8 {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A mirror that reflects the `Int8` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `Int8` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
