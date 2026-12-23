/// Operations declared on `SIMDMask` by the Swift standard library.
extension SIMDMask {

  /// Read the property `SIMDMask.scalarCount` for a value of type `Int`.
  var scalarCount: Int

  /// Returns a vector mask with `true` or `false` randomly assigned in each lane, using the given generator as a source for randomness.
  static func random(using generator: inout T) -> SIMDMask

  /// Returns a vector mask with `true` or `false` randomly assigned in each lane.
  static func random() -> SIMDMask

}
