/// Operations declared on `FloatingPoint` by the Swift standard library.
extension FloatingPoint {

  /// Access the type member `FloatingPoint.ulpOfOne`.
  static var ulpOfOne: Self

  /// Call `FloatingPoint.rounded` for a value of type `Self`.
  func rounded(_ rule: FloatingPointRoundingRule) -> Self

  /// Call `FloatingPoint.rounded` for a value of type `Self`.
  func rounded() -> Self

  /// Call `FloatingPoint.round`.
  func round() -> Void

  /// Read the property `FloatingPoint.nextDown` for a value of type `Self`.
  var nextDown: Self

  /// Call `FloatingPoint.truncatingRemainder` for a value of type `Self`.
  func truncatingRemainder(dividingBy other: Self) -> Self

  /// Call `FloatingPoint.remainder` for a value of type `Self`.
  func remainder(dividingBy other: Self) -> Self

  /// Call `FloatingPoint.squareRoot` for a value of type `Self`.
  func squareRoot() -> Self

  /// Call `FloatingPoint.addingProduct` for a value of type `Self`.
  func addingProduct(_ lhs: Self, _ rhs: Self) -> Self

  /// Access the type member `FloatingPoint.minimum` for a value of type `Self`.
  static func minimum(_ x: Self, _ y: Self) -> Self

  /// Access the type member `FloatingPoint.maximum` for a value of type `Self`.
  static func maximum(_ x: Self, _ y: Self) -> Self

  /// Access the type member `FloatingPoint.minimumMagnitude` for a value of type `Self`.
  static func minimumMagnitude(_ x: Self, _ y: Self) -> Self

  /// Access the type member `FloatingPoint.maximumMagnitude` for a value of type `Self`.
  static func maximumMagnitude(_ x: Self, _ y: Self) -> Self

  /// Read the property `FloatingPoint.floatingPointClass` for a value of type `FloatingPointClassification`.
  var floatingPointClass: FloatingPointClassification

}
