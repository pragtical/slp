/// Operations declared on `Bool` by the Swift standard library.
extension Bool {

  /// Returns a random Boolean value, using the given generator as a source for randomness.
  static func random(using generator: inout T) -> Bool

  /// Returns a random Boolean value.
  static func random() -> Bool

  /// A textual representation of the Boolean value.
  var description: String

  /// Hashes the essential components of this value by feeding them into the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// Toggles the Boolean variable's value.
  func toggle() -> Void

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A mirror that reflects the `Bool` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `Bool` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
