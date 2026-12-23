/// Operations declared on `Cell` by the Swift standard library.
extension Cell {

  /// Call `Cell.withUnsafePointer` for a value of type `Result) -> Result`.
  func withUnsafePointer(_ body: (UnsafePointer<Value>) throws(E) -> Result) -> Result

  /// Unsafely accesses the value within the cell through a borrow.
  var unsafeBorrow: Value

  /// Read the property `Cell.value` for a value of type `Value`.
  var value: Value

}
