/// Operations declared on `Float16` by the Swift standard library.
extension Float16 {

  /// Encodes this value into the given encoder.
  func encode(to encoder: any Encoder) -> Void

  /// A textual representation of the value.
  var description: String

  /// A textual representation of the value, suitable for debugging.
  var debugDescription: String

  /// Call `Float16.write`.
  func write(to target: inout Target) -> Void

  /// Access the type member `Float16.exponentBitCount`.
  static var exponentBitCount: Int

  /// Access the type member `Float16.significandBitCount`.
  static var significandBitCount: Int

  /// The bit pattern of the value's encoding.
  var bitPattern: UInt16

  /// Read the property `Float16.sign` for a value of type `FloatingPointSign`.
  var sign: FloatingPointSign

  /// Read the property `Float16.isSignMinus` for a value of type `Bool`.
  var isSignMinus: Bool

  /// Read the property `Float16.exponentBitPattern` for a value of type `UInt`.
  var exponentBitPattern: UInt

  /// Read the property `Float16.significandBitPattern` for a value of type `UInt16`.
  var significandBitPattern: UInt16

  /// Read the property `Float16.isCanonical` for a value of type `Bool`.
  var isCanonical: Bool

  /// Access the type member `Float16.infinity`.
  static var infinity: Float16

  /// Access the type member `Float16.nan`.
  static var nan: Float16

  /// Access the type member `Float16.signalingNaN`.
  static var signalingNaN: Float16

  /// Access the type member `Float16.quietNaN`.
  static var quietNaN: Float16

  /// Access the type member `Float16.greatestFiniteMagnitude`.
  static var greatestFiniteMagnitude: Float16

  /// Access the type member `Float16.pi`.
  static var pi: Float16

  /// Read the property `Float16.ulp` for a value of type `Float16`.
  var ulp: Float16

  /// Access the type member `Float16.leastNormalMagnitude`.
  static var leastNormalMagnitude: Float16

  /// Access the type member `Float16.leastNonzeroMagnitude`.
  static var leastNonzeroMagnitude: Float16

  /// The unit in the last place of 1.0.
  static var ulpOfOne: Float16

  /// Read the property `Float16.exponent` for a value of type `Int`.
  var exponent: Int

  /// Read the property `Float16.significand` for a value of type `Float16`.
  var significand: Float16

  /// Read the property `Float16.nextUp` for a value of type `Float16`.
  var nextUp: Float16

  /// Call `Float16.round`.
  func round(_ rule: FloatingPointRoundingRule) -> Void

  /// Call `Float16.negate`.
  func negate() -> Void

  /// Call `Float16.formRemainder`.
  func formRemainder(dividingBy other: Float16) -> Void

  /// Call `Float16.formTruncatingRemainder`.
  func formTruncatingRemainder(dividingBy other: Float16) -> Void

  /// Call `Float16.formSquareRoot`.
  func formSquareRoot() -> Void

  /// Call `Float16.addProduct`.
  func addProduct(_ lhs: Float16, _ rhs: Float16) -> Void

  /// Call `Float16.isEqual` for a value of type `Bool`.
  func isEqual(to other: Float16) -> Bool

  /// Call `Float16.isLess` for a value of type `Bool`.
  func isLess(than other: Float16) -> Bool

  /// Call `Float16.isLessThanOrEqualTo` for a value of type `Bool`.
  func isLessThanOrEqualTo(_ other: Float16) -> Bool

  /// Read the property `Float16.isNormal` for a value of type `Bool`.
  var isNormal: Bool

  /// Read the property `Float16.isFinite` for a value of type `Bool`.
  var isFinite: Bool

  /// Read the property `Float16.isZero` for a value of type `Bool`.
  var isZero: Bool

  /// Read the property `Float16.isSubnormal` for a value of type `Bool`.
  var isSubnormal: Bool

  /// Read the property `Float16.isInfinite` for a value of type `Bool`.
  var isInfinite: Bool

  /// Read the property `Float16.isNaN` for a value of type `Bool`.
  var isNaN: Bool

  /// Read the property `Float16.isSignalingNaN` for a value of type `Bool`.
  var isSignalingNaN: Bool

  /// Read the property `Float16.binade` for a value of type `Float16`.
  var binade: Float16

  /// Read the property `Float16.significandWidth` for a value of type `Int`.
  var significandWidth: Int

  /// Call `Float16.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `Float16.magnitude` for a value of type `Float16`.
  var magnitude: Float16

  /// Call `Float16.distance` for a value of type `Float16`.
  func distance(to other: Float16) -> Float16

  /// Returns a value that is offset the specified distance from this value.
  func advanced(by amount: Float16) -> Float16

}
