/// Operations declared on `Float` by the Swift standard library.
extension Float {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A textual representation of the value.
  var description: String

  /// A textual representation of the value, suitable for debugging.
  var debugDescription: String

  /// Call `Float.write`.
  func write(to target: inout Target) -> Void

  /// Access the type member `Float.exponentBitCount`.
  static var exponentBitCount: Int

  /// Access the type member `Float.significandBitCount`.
  static var significandBitCount: Int

  /// The bit pattern of the value's encoding.
  var bitPattern: UInt32

  /// Read the property `Float.sign` for a value of type `FloatingPointSign`.
  var sign: FloatingPointSign

  /// Read the property `Float.isSignMinus` for a value of type `Bool`.
  var isSignMinus: Bool

  /// Read the property `Float.exponentBitPattern` for a value of type `UInt`.
  var exponentBitPattern: UInt

  /// Read the property `Float.significandBitPattern` for a value of type `UInt32`.
  var significandBitPattern: UInt32

  /// Read the property `Float.isCanonical` for a value of type `Bool`.
  var isCanonical: Bool

  /// Access the type member `Float.infinity`.
  static var infinity: Float

  /// Access the type member `Float.nan`.
  static var nan: Float

  /// Access the type member `Float.signalingNaN`.
  static var signalingNaN: Float

  /// Access the type member `Float.quietNaN`.
  static var quietNaN: Float

  /// Access the type member `Float.greatestFiniteMagnitude`.
  static var greatestFiniteMagnitude: Float

  /// Access the type member `Float.pi`.
  static var pi: Float

  /// Read the property `Float.ulp` for a value of type `Float`.
  var ulp: Float

  /// Access the type member `Float.leastNormalMagnitude`.
  static var leastNormalMagnitude: Float

  /// Access the type member `Float.leastNonzeroMagnitude`.
  static var leastNonzeroMagnitude: Float

  /// The unit in the last place of 1.0.
  static var ulpOfOne: Float

  /// Read the property `Float.exponent` for a value of type `Int`.
  var exponent: Int

  /// Read the property `Float.significand` for a value of type `Float`.
  var significand: Float

  /// Read the property `Float.nextUp` for a value of type `Float`.
  var nextUp: Float

  /// Call `Float.round`.
  func round(_ rule: FloatingPointRoundingRule) -> Void

  /// Call `Float.negate`.
  func negate() -> Void

  /// Call `Float.formRemainder`.
  func formRemainder(dividingBy other: Float) -> Void

  /// Call `Float.formTruncatingRemainder`.
  func formTruncatingRemainder(dividingBy other: Float) -> Void

  /// Call `Float.formSquareRoot`.
  func formSquareRoot() -> Void

  /// Call `Float.addProduct`.
  func addProduct(_ lhs: Float, _ rhs: Float) -> Void

  /// Call `Float.isEqual` for a value of type `Bool`.
  func isEqual(to other: Float) -> Bool

  /// Call `Float.isLess` for a value of type `Bool`.
  func isLess(than other: Float) -> Bool

  /// Call `Float.isLessThanOrEqualTo` for a value of type `Bool`.
  func isLessThanOrEqualTo(_ other: Float) -> Bool

  /// Read the property `Float.isNormal` for a value of type `Bool`.
  var isNormal: Bool

  /// Read the property `Float.isFinite` for a value of type `Bool`.
  var isFinite: Bool

  /// Read the property `Float.isZero` for a value of type `Bool`.
  var isZero: Bool

  /// Read the property `Float.isSubnormal` for a value of type `Bool`.
  var isSubnormal: Bool

  /// Read the property `Float.isInfinite` for a value of type `Bool`.
  var isInfinite: Bool

  /// Read the property `Float.isNaN` for a value of type `Bool`.
  var isNaN: Bool

  /// Read the property `Float.isSignalingNaN` for a value of type `Bool`.
  var isSignalingNaN: Bool

  /// Read the property `Float.binade` for a value of type `Float`.
  var binade: Float

  /// Read the property `Float.significandWidth` for a value of type `Int`.
  var significandWidth: Int

  /// Call `Float.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `Float.magnitude` for a value of type `Float`.
  var magnitude: Float

  /// Call `Float.distance` for a value of type `Float`.
  func distance(to other: Float) -> Float

  /// Returns a value that is offset the specified distance from this value.
  func advanced(by amount: Float) -> Float

  /// A mirror that reflects the `Float` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `Float` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
