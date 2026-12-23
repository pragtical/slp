/// Operations declared on `MutableRef` by the Swift standard library.
extension MutableRef {

  /// Converts this exclusive reference into a shared reference to a cell containing the referenced value.
  func mutableCell() -> Ref<MutableCell<Value>>

  /// Dereferences the mutable reference allowing for in-place reads and writes to the underlying value.
  var value: Value

}
