/// Operations declared on `MutableCell` by the Swift standard library.
extension MutableCell {

  /// Call `MutableCell.withUnsafeMutablePointer` for a value of type `Result) -> Result`.
  func withUnsafeMutablePointer(_ body: (UnsafeMutablePointer<Value>) throws(E) -> Result) -> Result

  /// Call `MutableCell.replace` for a value of type `Value`.
  func replace(with newValue: consuming Value) -> Value

  /// Call `MutableCell.set`.
  func set(_ newValue: consuming Value) -> Void

  /// Unsafely accesses the value within the cell through a borrow.
  var unsafeBorrow: Value

  /// Read the property `MutableCell.value` for a value of type `Value`.
  var value: Value

}
