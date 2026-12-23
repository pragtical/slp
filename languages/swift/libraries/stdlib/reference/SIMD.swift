/// Operations declared on `SIMD` by the Swift standard library.
extension SIMD {

  /// The valid indices for subscripting the vector.
  var indices: Range<Int>

  /// Hashes the elements of the vector using the given hasher.
  func hash(into hasher: inout Hasher) -> Void

  /// Encodes the scalars of this vector into the given encoder in an unkeyed container.
  func encode(to encoder: Encoder) -> Void

  /// A textual description of the vector.
  var description: String

  /// Replaces elements of this vector with elements of `other` in the lanes where `mask` is `true`.
  func replace(with other: Self, where mask: SIMDMask<MaskStorage>) -> Void

  /// The least element in the vector.
  func min() -> Scalar

  /// The greatest element in the vector.
  func max() -> Scalar

  /// Replaces elements of this vector with `other` in the lanes where `mask` is `true`.
  func replace(with other: Scalar, where mask: SIMDMask<MaskStorage>) -> Void

  /// Returns a copy of this vector, with elements replaced by elements of `other` in the lanes where `mask` is `true`.
  func replacing(with other: Self, where mask: SIMDMask<MaskStorage>) -> Self

  /// Returns a copy of this vector, with elements `other` in the lanes where `mask` is `true`.
  func replacing(with other: Scalar, where mask: SIMDMask<MaskStorage>) -> Self

  /// Call `SIMD.clamp`.
  func clamp(lowerBound: Self, upperBound: Self) -> Void

  /// Call `SIMD.clamped` for a value of type `Self`.
  func clamped(lowerBound: Self, upperBound: Self) -> Self

  /// A vector with zero in all lanes.
  static var zero: Self

  /// A vector with one in all lanes.
  static var one: Self

  /// Returns a vector with random values from within the specified range in all lanes, using the given generator as a source for randomness.
  static func random(in range: Range<Scalar>, using generator: inout T) -> Self

  /// Returns a vector with random values from within the specified range in all lanes.
  static func random(in range: Range<Scalar>) -> Self

  /// Returns a vector with random values from within the specified range in all lanes, using the given generator as a source for randomness.
  static func random(in range: ClosedRange<Scalar>, using generator: inout T) -> Self

  /// Returns a vector with random values from within the specified range in all lanes.
  static func random(in range: ClosedRange<Scalar>) -> Self

  /// Read the property `SIMD.leadingZeroBitCount` for a value of type `Self`.
  var leadingZeroBitCount: Self

  /// Read the property `SIMD.trailingZeroBitCount` for a value of type `Self`.
  var trailingZeroBitCount: Self

  /// Read the property `SIMD.nonzeroBitCount` for a value of type `Self`.
  var nonzeroBitCount: Self

  /// Returns the sum of the scalars in the vector, computed with wrapping addition.
  func wrappedSum() -> Scalar

  /// Call `SIMD.addingProduct` for a value of type `Self`.
  func addingProduct(_ a: Self, _ b: Self) -> Self

  /// Call `SIMD.squareRoot` for a value of type `Self`.
  func squareRoot() -> Self

  /// A vector formed by rounding each lane of the source vector to an integral value according to the specified rounding `rule`.
  func rounded(_ rule: FloatingPointRoundingRule) -> Self

  /// The sum of the scalars in the vector.
  func sum() -> Scalar

  /// Call `SIMD.addingProduct` for a value of type `Self`.
  func addingProduct(_ a: Scalar, _ b: Self) -> Self

  /// Call `SIMD.addingProduct` for a value of type `Self`.
  func addingProduct(_ a: Self, _ b: Scalar) -> Self

  /// Call `SIMD.addProduct`.
  func addProduct(_ a: Self, _ b: Self) -> Void

  /// Call `SIMD.addProduct`.
  func addProduct(_ a: Scalar, _ b: Self) -> Void

  /// Call `SIMD.addProduct`.
  func addProduct(_ a: Self, _ b: Scalar) -> Void

  /// Call `SIMD.formSquareRoot`.
  func formSquareRoot() -> Void

  /// Call `SIMD.round`.
  func round(_ rule: FloatingPointRoundingRule) -> Void

}
