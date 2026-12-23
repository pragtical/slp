/// Operations declared on `Int64` by the Swift standard library.
extension Int64 {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A mirror that reflects the `Int64` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `Int64` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
