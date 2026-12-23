/// Operations declared on `Ref` by the Swift standard library.
extension Ref {

  /// Returns a reference to the referenced value as a constant cell.
  func cell() -> Ref<Cell<Value>>

  /// Dereferences the constant reference allowing for in-place reads to the underlying value.
  var value: Value

}
