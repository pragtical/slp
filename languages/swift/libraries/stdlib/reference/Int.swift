/// Operations declared on `Int` by the Swift standard library.
extension Int {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// Read the property `Int.codingKey` for a value of type `CodingKey`.
  var codingKey: CodingKey

  /// A mirror that reflects the `Int` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `Int` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
