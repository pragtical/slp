/// Operations declared on `Float80` by the Swift standard library.
extension Float80 {

  /// A textual representation of the value.
  var description: String

  /// A textual representation of the value, suitable for debugging.
  var debugDescription: String

  /// Call `Float80.write`.
  func write(to target: inout Target) -> Void

  /// Access the type member `Float80.exponentBitCount`.
  static var exponentBitCount: Int

  /// Access the type member `Float80.significandBitCount`.
  static var significandBitCount: Int

  /// Read the property `Float80.sign` for a value of type `FloatingPointSign`.
  var sign: FloatingPointSign

  /// Read the property `Float80.exponentBitPattern` for a value of type `UInt`.
  var exponentBitPattern: UInt

  /// Read the property `Float80.significandBitPattern` for a value of type `UInt64`.
  var significandBitPattern: UInt64

  /// Read the property `Float80.isCanonical` for a value of type `Bool`.
  var isCanonical: Bool

  /// Access the type member `Float80.infinity`.
  static var infinity: Float80

  /// Access the type member `Float80.nan`.
  static var nan: Float80

  /// Access the type member `Float80.signalingNaN`.
  static var signalingNaN: Float80

  /// Access the type member `Float80.quietNaN`.
  static var quietNaN: Float80

  /// Access the type member `Float80.greatestFiniteMagnitude`.
  static var greatestFiniteMagnitude: Float80

  /// Access the type member `Float80.pi`.
  static var pi: Float80

  /// Read the property `Float80.ulp` for a value of type `Float80`.
  var ulp: Float80

  /// Access the type member `Float80.leastNormalMagnitude`.
  static var leastNormalMagnitude: Float80

  /// Access the type member `Float80.leastNonzeroMagnitude`.
  static var leastNonzeroMagnitude: Float80

  /// The unit in the last place of 1.0.
  static var ulpOfOne: Float80

  /// Read the property `Float80.exponent` for a value of type `Int`.
  var exponent: Int

  /// Read the property `Float80.significand` for a value of type `Float80`.
  var significand: Float80

  /// Read the property `Float80.nextUp` for a value of type `Float80`.
  var nextUp: Float80

  /// Call `Float80.round`.
  func round(_ rule: FloatingPointRoundingRule) -> Void

  /// Call `Float80.negate`.
  func negate() -> Void

  /// Call `Float80.formRemainder`.
  func formRemainder(dividingBy other: Float80) -> Void

  /// Call `Float80.formTruncatingRemainder`.
  func formTruncatingRemainder(dividingBy other: Float80) -> Void

  /// Call `Float80.formSquareRoot`.
  func formSquareRoot() -> Void

  /// Call `Float80.addProduct`.
  func addProduct(_ lhs: Float80, _ rhs: Float80) -> Void

  /// Call `Float80.isEqual` for a value of type `Bool`.
  func isEqual(to other: Float80) -> Bool

  /// Call `Float80.isLess` for a value of type `Bool`.
  func isLess(than other: Float80) -> Bool

  /// Call `Float80.isLessThanOrEqualTo` for a value of type `Bool`.
  func isLessThanOrEqualTo(_ other: Float80) -> Bool

  /// Read the property `Float80.isNormal` for a value of type `Bool`.
  var isNormal: Bool

  /// Read the property `Float80.isFinite` for a value of type `Bool`.
  var isFinite: Bool

  /// Read the property `Float80.isZero` for a value of type `Bool`.
  var isZero: Bool

  /// Read the property `Float80.isSubnormal` for a value of type `Bool`.
  var isSubnormal: Bool

  /// Read the property `Float80.isInfinite` for a value of type `Bool`.
  var isInfinite: Bool

  /// Read the property `Float80.isNaN` for a value of type `Bool`.
  var isNaN: Bool

  /// Read the property `Float80.isSignalingNaN` for a value of type `Bool`.
  var isSignalingNaN: Bool

  /// Read the property `Float80.binade` for a value of type `Float80`.
  var binade: Float80

  /// Read the property `Float80.significandWidth` for a value of type `Int`.
  var significandWidth: Int

  /// Call `Float80.hash`.
  func hash(into hasher: inout Hasher) -> Void

  /// Read the property `Float80.magnitude` for a value of type `Float80`.
  var magnitude: Float80

  /// Call `Float80.distance` for a value of type `Float80`.
  func distance(to other: Float80) -> Float80

  /// Returns a value that is offset the specified distance from this value.
  func advanced(by amount: Float80) -> Float80

  /// A mirror that reflects the Float80 instance.
  var customMirror: Mirror

}
