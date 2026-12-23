/// Operations declared on `Double` by the Swift standard library.
extension Double {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A textual representation of the value.
  var description: String

  /// A textual representation of the value, suitable for debugging.
  var debugDescription: String

  /// Call `Double.write`.
  func write(to target: inout Target) -> Void

  /// Access the type member `Double.exponentBitCount`.
  static var exponentBitCount: Int

  /// Access the type member `Double.significandBitCount`.
  static var significandBitCount: Int

  /// The bit pattern of the value's encoding.
  var bitPattern: UInt64

  /// Read the property `Double.sign` for a value of type `FloatingPointSign`.
  var sign: FloatingPointSign

  /// Read the property `Double.isSignMinus` for a value of type `Bool`.
  var isSignMinus: Bool

  /// Read the property `Double.exponentBitPattern` for a value of type `UInt`.
  var exponentBitPattern: UInt

  /// Read the property `Double.significandBitPattern` for a value of type `UInt64`.
  var significandBitPattern: UInt64

  /// Read the property `Double.isCanonical` for a value of type `Bool`.
  var isCanonical: Bool

  /// Access the type member `Double.infinity`.
  static var infinity: Double

  /// Access the type member `Double.nan`.
  static var nan: Double

  /// Access the type member `Double.signalingNaN`.
  static var signalingNaN: Double

  /// Access the type member `Double.quietNaN`.
  static var quietNaN: Double

  /// Access the type member `Double.greatestFiniteMagnitude`.
  static var greatestFiniteMagnitude: Double

  /// Access the type member `Double.pi`.
  static var pi: Double

  /// Read the property `Double.ulp` for a value of type `Double`.
  var ulp: Double

  /// Access the type member `Double.leastNormalMagnitude`.
  static var leastNormalMagnitude: Double

  /// Access the type member `Double.leastNonzeroMagnitude`.
  static var leastNonzeroMagnitude: Double

  /// The unit in the last place of 1.0.
  static var ulpOfOne: Double

  /// Read the property `Double.exponent` for a value of type `Int`.
  var exponent: Int

  /// Read the property `Double.significand` for a value of type `Double`.
  var significand: Double

  /// Read the property `Double.nextUp` for a value of type `Double`.
  var nextUp: Double

  /// Call `Double.round`.
  func round(_ rule: FloatingPointRoundingRule) -> Void

  /// Call `Double.negate`.
  func negate() -> Void

  /// Call `Double.formRemainder`.
  func formRemainder(dividingBy other: Double) -> Void

  /// Call `Double.formTruncatingRemainder`.
  func formTruncatingRemainder(dividingBy other: Double) -> Void

  /// Call `Double.formSquareRoot`.
  func formSquareRoot() -> Void

  /// Call `Double.addProduct`.
  func addProduct(_ lhs: Double, _ rhs: Double) -> Void

  /// Call `Double.isEqual` for a value of type `Bool`.
  func isEqual(to other: Double) -> Bool

  /// Call `Double.isLess` for a value of type `Bool`.
  func isLess(than other: Double) -> Bool

  /// Call `Double.isLessThanOrEqualTo` for a value of type `Bool`.
  func isLessThanOrEqualTo(_ other: Double) -> Bool

  /// Read the property `Double.isNormal` for a value of type `Bool`.
  var isNormal: Bool

  /// Read the property `Double.isFinite` for a value of type `Bool`.
  var isFinite: Bool

  /// Read the property `Double.isZero` for a value of type `Bool`.
  var isZero: Bool

  /// Read the property `Double.isSubnormal` for a value of type `Bool`.
  var isSubnormal: Bool

  /// Read the property `Double.isInfinite` for a value of type `Bool`.
  var isInfinite: Bool

  /// Read the property `Double.isNaN` for a value of type `Bool`.
  var isNaN: Bool

  /// Read the property `Double.isSignalingNaN` for a value of type `Bool`.
  var isSignalingNaN: Bool

  /// Read the property `Double.binade` for a value of type `Double`.
  var binade: Double

  /// Read the property `Double.significandWidth` for a value of type `Int`.
  var significandWidth: Int

  /// Call `Double.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `Double.magnitude` for a value of type `Double`.
  var magnitude: Double

  /// Call `Double.distance` for a value of type `Double`.
  func distance(to other: Double) -> Double

  /// Returns a value that is offset the specified distance from this value.
  func advanced(by amount: Double) -> Double

  /// A mirror that reflects the `Double` instance.
  var customMirror: Mirror

  /// A custom playground Quick Look for the `Double` instance.
  var customPlaygroundQuickLook: _PlaygroundQuickLook

}
